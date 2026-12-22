//
//  smoke_test.m
//
//  Runtime smoke test for the Sparkle 2.10.1 stub.  It links against the built
//  framework (-F build -framework Sparkle), so the bundle layout, the symlinks
//  and the install name (@rpath/Sparkle.framework/Versions/B/Sparkle) are
//  exercised by dyld.
//
//  It checks:
//    1. the class hierarchy and the runtime metadata dyld/the ObjC runtime need,
//    2. the behaviour the stub promises (nothing fetched, nothing newer, nothing
//       installed, no callbacks, no UI),
//    3. the symbols Telegram's binary imports (SPUUpdater, SUAppcastItem,
//       SUStandardVersionComparator, SUUpdatePermissionResponse,
//       SUSparkleErrorDomain).
//
//  Exit status: 0 = all checks passed.
//

#import <Foundation/Foundation.h>
#import <objc/runtime.h>

#import "Sparkle.h"

static unsigned gChecks = 0, gFailures = 0;

#define CHECK(cond, ...)                                                        \
    do {                                                                        \
        gChecks++;                                                              \
        if (!(cond)) {                                                          \
            gFailures++;                                                        \
            printf("  FAIL  %s:%d  ", __FILE__, __LINE__);                      \
            printf(__VA_ARGS__);                                                \
            printf("\n");                                                       \
        }                                                                       \
    } while (0)

// A stand-in for Telegram's ExternalUpdateDriver: an ordinary object that the
// updater only stores, never messages.
@interface ProbeDriver : NSObject
@end
@implementation ProbeDriver
@end

static void CheckHierarchy(void)
{
    printf("  hierarchy & metadata\n");
    CHECK([SPUUpdater superclass] == [NSObject class], "SPUUpdater super");
    CHECK([SUAppcastItem superclass] == [NSObject class], "SUAppcastItem super");
    CHECK([SUUpdatePermissionResponse superclass] == [NSObject class],
          "SUUpdatePermissionResponse super");
    CHECK([SUStandardVersionComparator superclass] == [NSObject class],
          "SUStandardVersionComparator super");

    CHECK([SPUUpdater conformsToProtocol:@protocol(SPUUpdaterCycleDelegate)],
          "SPUUpdater <SPUUpdaterCycleDelegate>");
    CHECK([SPUUpdater conformsToProtocol:@protocol(SPUUpdaterTimerDelegate)],
          "SPUUpdater <SPUUpdaterTimerDelegate>");
    CHECK([SUAppcastItem conformsToProtocol:@protocol(NSSecureCoding)],
          "SUAppcastItem <NSSecureCoding>");
    CHECK([SUUpdatePermissionResponse conformsToProtocol:@protocol(NSSecureCoding)],
          "SUUpdatePermissionResponse <NSSecureCoding>");
    CHECK([SUStandardVersionComparator conformsToProtocol:@protocol(SUVersionComparison)],
          "SUStandardVersionComparator <SUVersionComparison>");

    // -cxx_destruct is emitted by ARC for classes that own objects; a subclass
    // compiled against the real framework calls it through super.
    for (Class cls in @[ [SPUUpdater class], [SUAppcastItem class],
                         [SUUpdatePermissionResponse class] ]) {
        CHECK(class_getInstanceMethod(cls, sel_registerName(".cxx_destruct")) != NULL,
              "%s has no -cxx_destruct", class_getName(cls));
    }
    CHECK(class_getInstanceMethod([SUStandardVersionComparator class],
                                  sel_registerName(".cxx_destruct")) == NULL,
          "SUStandardVersionComparator unexpectedly has -cxx_destruct");

    CHECK(SUSparkleErrorDomain != nil, "SUSparkleErrorDomain is nil");
    CHECK([SUSparkleErrorDomain isEqualToString:@"SUSparkleErrorDomain"],
          "SUSparkleErrorDomain has an unexpected value: %s", SUSparkleErrorDomain.UTF8String);

    CHECK([SPUUpdater automaticallyNotifiesObserversOfAutomaticallyChecksForUpdates] == YES,
          "+automaticallyNotifiesObserversOfAutomaticallyChecksForUpdates");
    CHECK([SPUUpdater keyPathsForValuesAffectingAutomaticallyChecksForUpdates] != nil,
          "+keyPathsForValuesAffectingAutomaticallyChecksForUpdates is nil");
}

static void CheckKillSwitches(void)
{
    printf("  kill switches\n");

    // Version comparison answers NSOrderedSame for anything, so no appcast
    // item can look newer than the running build.
    SUStandardVersionComparator *cmp = [SUStandardVersionComparator defaultComparator];
    CHECK(cmp != nil, "defaultComparator is nil");
    CHECK(cmp == [SUStandardVersionComparator defaultComparator],
          "defaultComparator is not a singleton");
    CHECK([cmp compareVersion:@"99999.0" toVersion:@"1.0"] == NSOrderedSame,
          "compareVersion reported a difference");
    CHECK([cmp compareVersion:@"1.0" toVersion:@"99999.0"] == NSOrderedSame,
          "compareVersion reported a difference");

    // Appcast items are neutral storage objects.
    SUAppcastItem *empty = [SUAppcastItem emptyAppcastItem];
    CHECK(empty != nil, "+emptyAppcastItem returned nil");
    CHECK(empty.versionString.length == 0, "empty item versionString");
    CHECK(empty.displayVersionString.length == 0, "empty item displayVersionString");
    CHECK(empty.contentLength == 0, "empty item contentLength");
    CHECK(empty.isDeltaUpdate == NO, "isDeltaUpdate");
    CHECK(empty.isMacOsUpdate == NO, "isMacOsUpdate");
    CHECK(empty.isInformationOnlyUpdate == NO, "isInformationOnlyUpdate");
    CHECK(empty.isCriticalUpdate == NO, "isCriticalUpdate");
    CHECK(empty.isMajorUpgrade == NO, "isMajorUpgrade");
    CHECK(empty.hardwareRequirements != nil, "hardwareRequirements is nil");
    CHECK(empty.installationType.length > 0, "installationType is empty");
    CHECK(empty.propertiesDictionary != nil, "propertiesDictionary is nil");

    NSDictionary *dict = @{ @"title" : @"New",
                            @"sparkle:version" : @"2",
                            @"sparkle:shortVersionString" : @"2.0" };
    SUAppcastItem *item = [[SUAppcastItem alloc] initWithDictionary:dict];
    CHECK(item != nil, "initWithDictionary: returned nil");
    CHECK([item.versionString isEqualToString:@"2"], "versionString lost");
    CHECK([item.displayVersionString isEqualToString:@"2.0"], "displayVersionString lost");
    CHECK([item.title isEqualToString:@"New"], "title lost");
    CHECK(item.propertiesDictionary != nil, "propertiesDictionary lost");

    // Permission responses are plain value objects.
    SUUpdatePermissionResponse *response =
        [[SUUpdatePermissionResponse alloc] initWithAutomaticUpdateChecks:YES
                                                          sendSystemProfile:YES];
    CHECK(response != nil, "permission response failed to initialise");
    CHECK(response.automaticUpdateChecks == YES, "automaticUpdateChecks lost");
    CHECK(response.sendSystemProfile == YES, "sendSystemProfile lost");
    CHECK(response.automaticUpdateDownloading == nil,
          "automaticUpdateDownloading should be nil");
    SUUpdatePermissionResponse *response2 =
        [[SUUpdatePermissionResponse alloc] initWithAutomaticUpdateChecks:NO
                                   automaticUpdateDownloading:@NO
                                           sendSystemProfile:NO];
    CHECK(response2.automaticUpdateDownloading != nil, "automaticUpdateDownloading lost");
    CHECK([response2.automaticUpdateDownloading boolValue] == NO,
          "automaticUpdateDownloading value lost");
}

static void CheckUpdater(void)
{
    printf("  updater façade\n");
    ProbeDriver *driver = [[ProbeDriver alloc] init];
    NSBundle *bundle = [NSBundle mainBundle];

    SPUUpdater *updater = [[SPUUpdater alloc] initWithHostBundle:bundle
                                               applicationBundle:bundle
                                                      userDriver:(id)driver
                                                        delegate:(id)driver];
    CHECK(updater != nil, "SPUUpdater failed to initialise");
    CHECK(updater.hostBundle == bundle, "hostBundle lost");

    NSError *error = [NSError errorWithDomain:@"sentinel" code:1 userInfo:nil];
    CHECK([updater startUpdater:&error] == YES, "startUpdater: returned NO");
    CHECK(error == nil, "startUpdater: left an error");

    CHECK(updater.canCheckForUpdates == NO, "canCheckForUpdates");
    CHECK(updater.sessionInProgress == NO, "sessionInProgress");
    CHECK(updater.allowsAutomaticUpdates == NO, "allowsAutomaticUpdates");
    CHECK(updater.automaticallyChecksForUpdates == NO, "automaticallyChecksForUpdates");
    CHECK(updater.automaticallyDownloadsUpdates == NO, "automaticallyDownloadsUpdates");
    CHECK(updater.sendsSystemProfile == NO, "sendsSystemProfile");
    CHECK(updater.updateCheckInterval > 365 * 24 * 3600, "updateCheckInterval is short");
    CHECK(updater.lastUpdateCheckDate == nil, "lastUpdateCheckDate");
    CHECK(updater.systemProfileArray != nil, "systemProfileArray is nil");
    CHECK(updater.systemProfileArray.count == 0, "systemProfileArray is not empty");
    CHECK(updater.userAgentString.length > 0, "userAgentString is empty");

    [updater setAutomaticallyChecksForUpdates:YES];
    [updater setAutomaticallyDownloadsUpdates:YES];
    [updater setSendsSystemProfile:YES];
    CHECK(updater.automaticallyChecksForUpdates == NO,
          "automaticallyChecksForUpdates reads YES");
    CHECK(updater.automaticallyDownloadsUpdates == NO,
          "automaticallyDownloadsUpdates reads YES");
    CHECK(updater.sendsSystemProfile == NO, "sendsSystemProfile reads YES");

    NSURL *feed = [NSURL URLWithString:@"https://example.com/appcast.xml"];
    [updater setFeedURL:feed];
    CHECK([updater.feedURL.absoluteString isEqualToString:feed.absoluteString],
          "feedURL lost");
    CHECK([updater clearFeedURLFromUserDefaults] == nil,
          "clearFeedURLFromUserDefaults returned a URL");

    [updater setUserAgentString:@"TestAgent/1"];
    CHECK([updater.userAgentString isEqualToString:@"TestAgent/1"], "userAgentString lost");
    [updater setHttpHeaders:@{ @"X-Test" : @"1" }];
    CHECK([updater.httpHeaders[@"X-Test"] isEqualToString:@"1"], "httpHeaders lost");

    // Every entry point is inert and must return without doing anything.
    [updater checkForUpdates];
    [updater checkForUpdatesInBackground];
    [updater checkForUpdateInformation];
    [updater resetUpdateCycle];
    [updater resetUpdateCycleAfterShortDelay];
    [updater cancelNextUpdateCycle];
    [updater updaterTimerDidFire];
    [updater updateAutomaticCheckSettingChanged:[NSObject new]];
    [updater setCanCheckForUpdates:YES];
    [updater setSessionInProgress:YES];
    [updater setUpdateCheckInterval:60.0];
    CHECK(updater.canCheckForUpdates == NO, "canCheckForUpdates after setter");
    CHECK(updater.sessionInProgress == NO, "sessionInProgress after setter");

    SPUUpdater *plain = [[SPUUpdater alloc] init];
    CHECK(plain != nil, "init returned nil");
    SPUUpdater *forBundle = [[SPUUpdater alloc] initForBundle:bundle];
    CHECK(forBundle != nil, "initForBundle: returned nil");
}

int main(void)
{
    @autoreleasepool {
        printf("Sparkle stub smoke test\n");
        CheckHierarchy();
        CheckKillSwitches();
        CheckUpdater();
        printf("\n  %u checks, %u failures\n", gChecks, gFailures);
        return gFailures == 0 ? 0 : 1;
    }
}
