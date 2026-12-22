# SparkleStub

An inert replacement for

    /Applications/Telegram.app/Contents/Frameworks/Sparkle.framework

It keeps the API surface and drops the behaviour: the methods that check,
download, extract, install, relaunch or show UI do nothing.

Telegram 13.5.0 (build 283726) ships a fork of **Sparkle 2.10.1** (the
`SPU*` / `SU*` classes in framework version directory `Versions/B`). The stub
reproduces the part of that API the Telegram binary references.

```
Sparkle.framework/
├── Sparkle                -> Versions/Current/Sparkle
└── Versions/
    ├── Current            -> B
    └── B/Sparkle          (x86_64 + arm64)
```

The tree is the dylib and two symlinks. `make INFOPLIST=1` adds
`Versions/B/Resources/Info.plist` (codesign needs it if the app is re-signed),
`make HEADERS=1` adds `Versions/B/Headers/`.

## Why the old stub crashed the new Telegram

The previous stub was built for Telegram's older Sparkle 1.21.0 fork and lived
in `Versions/A`. Telegram 13.5.0 links

    @rpath/Sparkle.framework/Versions/B/Sparkle   (weak, compat 1.6.0, current 2.10.1)

so dyld found no `Versions/B/Sparkle` and skipped Sparkle entirely. The weak
import `_SUSparkleErrorDomain` was therefore bound to `NULL`, and Telegram
dereferenced it while setting up its updater:

    EXC_BAD_ACCESS (SIGSEGV) at 0x0000000000000000
    Telegram + 0x28e85c: ldr x22, [x8]     ; x8 = 0

Exporting `SUSparkleErrorDomain` and building the stub for `Versions/B` fixes
the crash.

## What Telegram uses

Measured from the shipped binary (`nm`, `otool -oV`, `tools/apidiff`).

5 symbols imported (`make check` asserts the stub exports all of them):

```
_OBJC_CLASS_$_SPUUpdater                  _OBJC_CLASS_$_SUAppcastItem
_OBJC_CLASS_$_SUStandardVersionComparator  _OBJC_CLASS_$_SUUpdatePermissionResponse
_SUSparkleErrorDomain
```

Telegram's Swift `ExternalUpdateDriver` conforms to `SPUUpdaterDelegate` and
`SPUUserDriver`, and passes itself to `SPUUpdater` as both delegate and user
driver. It calls the updater façade (`initWithHostBundle:applicationBundle:userDriver:delegate:`,
`startUpdater:`, `checkForUpdates`, `sessionInProgress`,
`setAutomaticallyChecksForUpdates:`, `setAutomaticallyDownloadsUpdates:`,
`clearFeedURLFromUserDefaults`, …). The stub provides every method the shipped
binary defines on the four classes, with matching type encodings.

## Where updates stop

1. `SPUUpdater` starts without a session: `-startUpdater:` clears the error and
   returns `YES`; `checkForUpdates`, `checkForUpdatesInBackground`,
   `checkForUpdateInformation`, `resetUpdateCycle*` and `cancelNextUpdateCycle`
   do nothing. No delegate or user-driver callback is ever invoked.
2. `SUStandardVersionComparator` answers `NSOrderedSame` for any input, so an
   appcast item is never newer than the running build.
3. `SUAppcastItem` is neutral storage: `+emptyAppcastItem` exists, derived
   booleans read `NO`, and a dictionary initializer echoes the fields it was
   given. Nothing parses an appcast and no item is produced by the stub.
4. `SUUpdatePermissionResponse` is a plain value object; it stores the three
   flags and does nothing with them.
5. `SUSparkleErrorDomain` is exported as `"SUSparkleErrorDomain"`.

The stub never fetches, downloads, extracts, installs, relaunches, opens a
window or schedules a timer. `SPARKLE_STUB_LOG=1` shows the entry points it
reaches.

## Build

```sh
make                        # x86_64 + arm64
make ARCH=arm64             # single architecture
make INFOPLIST=1 HEADERS=1  # add Info.plist and Headers
```

```
  built build/Sparkle
  Architectures in the fat file: build/Sparkle are: x86_64 arm64
    @rpath/Sparkle.framework/Versions/B/Sparkle
    current version 2.10.1
    compatibility version 1.6.0
    minos 11.0
```

The Mach-O versions satisfy the host's `LC_LOAD_DYLIB` (weak, compatibility
1.6.0, current 2.10.1). The deployment target matches the shipped framework
(11.0).

`TG=` may point at any app bundle: the Makefile reads the host executable from
its `Info.plist` (`CFBundleExecutable`).

## Verify

```sh
make test          # runtime smoke test, links the built framework through @rpath
make apidiff       # stub vs. the pristine Sparkle: classes, selectors,
                   # type encodings, protocol conformances
make check         # every Sparkle symbol the host imports is exported
make test-install  # install / restore / gate, against a throw-away app copy
make status        # stub or original in the app right now
```

`make test` (70 assertions) checks hierarchy/metadata, the kill switches and the
`SPUUpdater` façade.

```
  70 checks, 0 failures
  stubbed classes: 4   real classes: 47   errors: 0
  OK: every selector of every stubbed class matches the real framework
  imports from Sparkle: 5 symbols
  OK: the stub exports every Sparkle symbol the host imports
```

`make apidiff` compares against `Sparkle.framework.orig` when it exists, so the
reference stays the original.

`make test-install` copies the installed framework into a temp `Fake.app`, gives
it the same undefined Sparkle symbols Telegram has, and drives install/restore:

```
  21 checks, 0 failures
```

## Install / restore

```sh
make install     # gate, then move the original to Sparkle.framework.orig
                 # and copy the stub in
make restore     # move Sparkle.framework.orig back
```

* `install` runs `check` and `apidiff` against the framework that is installed
  and aborts on any error. `SKIP_CHECK=1` skips the gate.
* The Makefile signs nothing.
* `install` moves the original aside in place of copying it: one copy, kept next
  to the framework, outside `build/`, so `make clean` cannot delete it.
* `install` refuses to overwrite an existing `.orig` unless `FORCE=1`, which
  deletes it: the following `mv` would put the stub there.
* The app must not be running.

## Signing

The Makefile signs nothing and `install` leaves the app's own signature alone.

Measured on this machine (SIP disabled), with the stub installed in Telegram:

* The stub binds. `vmmap` on the running process lists
  `.../Sparkle.framework/Versions/B/Sparkle`, and `SPARKLE_STUB_LOG=1` prints
  the entry points Telegram reaches.
* The framework's own signature decides that, not the host's.
  `tools/library_validation_test.sh` measures it:

| host | framework | result |
|---|---|---|
| shipped signature kept, hardened, not re-signed | linker-signed ad-hoc | bound |
| real Team ID, hardened runtime | linker-signed ad-hoc | bound |
| ad-hoc, hardened runtime | ad-hoc | bound |
| ad-hoc, hardened runtime | unsigned | not bound; class symbol nil |

  The linker signs the dylib at build time (`flags=0x20002 (adhoc,linker-signed)`)
  and that is enough here. Case 4 is the one to avoid: `codesign` on an unsigned
  nested framework also blocks re-signing the host, which is why the harness
  gives the test copy an `Info.plist`.
* `codesign --verify` on Telegram fails, and it failed before this change: 28
  files in the app's seal (the `libswift*.dylib` back-deployment libraries) are
  absent from the bundle, and two `Autoupdate.app` binaries did not match the
  seal. Nothing consults the seal when a non-quarantined app launches.

Other machines have other AMFI and SIP states. If dyld there skips the image,
the weak link still launches the app and updates stop because Sparkle is absent.
`SPARKLE_STUB_LOG=1` tells you which case you are in.

## Tracing

`SPARKLE_STUB_LOG=1` prints every entry point the host reaches. From a launch of
the patched Telegram:

```sh
SPARKLE_STUB_LOG=1 /Applications/Telegram.app/Contents/MacOS/Telegram 2>&1 | grep SparkleStub
```

```
[SparkleStub] initWithHostBundle:applicationBundle:userDriver:delegate: -- no-op
[SparkleStub] startUpdater: -- inert, reporting started without a session
[SparkleStub] checkForUpdates -- refused
```

## Scope

This stub targets Telegram 13.5.0's Sparkle 2.10.1 fork (`Versions/B`). It does
not stub Sparkle classes the Telegram binary does not import (`SUAppcast`,
`SUHost`, `SPUDownloader*`, the driver classes, `TelegramAppcastFactory`, …).
`make apidiff` reports those as notes, not errors.
