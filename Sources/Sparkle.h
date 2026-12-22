//
//  Sparkle.h  (stub umbrella header)
//
//  Umbrella of this stub build, mirroring the name of Sparkle's own umbrella
//  header.  It exposes the Sparkle 2.x modules Telegram for macOS needs:
//
//      SPUUpdater / SPUUpdaterDelegate / SPUUserDriver
//      SUAppcastItem / SUStandardVersionComparator / SUUpdatePermissionResponse
//      SUSparkleErrorDomain
//
//  The headers in this directory are documentation: the host app is compiled
//  against Sparkle's real headers, and this build only has to match them at the
//  level of exported symbols, selectors and type encodings.
//  `make apidiff` verifies that against the framework that is installed.
//

#ifndef SPARKLE_STUB_UMBRELLA_H
#define SPARKLE_STUB_UMBRELLA_H

// Supporting declarations
#import "SPUUpdateCheck.h"
#import "SPUUserUpdateState.h"
#import "SPUAppcastSigningValidationStatus.h"
#import "SUErrors.h"

// Protocols
#import "SUVersionComparison.h"
#import "SPUUpdaterDelegate.h"
#import "SPUUserDriver.h"

// Update driver / façade
#import "SUStandardVersionComparator.h"
#import "SUAppcastItem.h"
#import "SUUpdatePermissionResponse.h"
#import "SPUUpdater.h"

#endif /* SPARKLE_STUB_UMBRELLA_H */
