//
//  SPUUpdater.m  (stub)
//

#import "SPUUpdater.h"
#import "SparkleStubInternal.h"

@implementation SPUUpdater
{
    NSBundle *_hostBundle;
    NSBundle *_applicationBundle;
    id<SPUUserDriver> _userDriver;
    __weak id<SPUUpdaterDelegate> _delegate;
    NSURL *_feedURL;
    NSString *_userAgentString;
    NSDictionary<NSString *, NSString *> *_httpHeaders;
    BOOL _canCheckForUpdates;
    BOOL _sessionInProgress;
    NSDate *_lastUpdateCheckDate;
}

- (instancetype)initWithHostBundle:(NSBundle *)hostBundle
                 applicationBundle:(NSBundle *)applicationBundle
                        userDriver:(id<SPUUserDriver>)userDriver
                          delegate:(id<SPUUpdaterDelegate>)delegate
{
    STUB_LOG_SEL();
    self = [super init];
    if (self) {
        _hostBundle = hostBundle ?: [NSBundle mainBundle];
        _applicationBundle = applicationBundle ?: _hostBundle;
        _userDriver = userDriver;
        _delegate = delegate;
        _userAgentString = @"Sparkle/2.10.1 (SparkleStub)";
        _canCheckForUpdates = NO;
        _sessionInProgress = NO;
    }
    return self;
}

- (instancetype)initForBundle:(NSBundle *)bundle
{
    STUB_LOG_SEL();
    return [self initWithHostBundle:bundle ?: [NSBundle mainBundle]
                  applicationBundle:bundle ?: [NSBundle mainBundle]
                         userDriver:nil
                           delegate:nil];
}

- (instancetype)init
{
    return [self initForBundle:[NSBundle mainBundle]];
}

- (void)dealloc {}

- (NSString *)description
{
    return [NSString stringWithFormat:@"<%@: %p (stub, updates disabled)>",
            NSStringFromClass([self class]), (void *)self];
}

- (BOOL)startUpdater:(NSError *__autoreleasing *)error
{
    STUB_LOG(@"startUpdater: -- inert, reporting started without a session");
    if (error != NULL) {
        *error = nil;
    }
    return YES;
}

- (void)checkForUpdates                  { STUB_LOG(@"checkForUpdates -- refused"); }
- (void)checkForUpdatesInBackground      { STUB_LOG(@"checkForUpdatesInBackground -- refused"); }
- (void)checkForUpdateInformation         { STUB_LOG(@"checkForUpdateInformation -- refused"); }
- (void)resetUpdateCycle                  { STUB_LOG_SEL(); }
- (void)resetUpdateCycleAfterShortDelay   { STUB_LOG_SEL(); }
- (void)cancelNextUpdateCycle             { STUB_LOG_SEL(); }
- (void)updaterTimerDidFire               { STUB_LOG_SEL(); }
- (void)updateAutomaticCheckSettingChanged:(id)notification { STUB_LOG_SEL(); }

- (void)setCanCheckForUpdates:(BOOL)canCheckForUpdates
{
    STUB_LOG(@"setCanCheckForUpdates:%d -- ignored", canCheckForUpdates);
}

- (void)setSessionInProgress:(BOOL)sessionInProgress
{
    STUB_LOG(@"setSessionInProgress:%d -- ignored", sessionInProgress);
}

- (NSURL *)clearFeedURLFromUserDefaults
{
    STUB_LOG_SEL();
    return nil;
}

- (void)setFeedURL:(NSURL *)feedURL
{
    STUB_LOG(@"setFeedURL:%@ -- stored, but no fetch happens", feedURL);
    _feedURL = [feedURL copy];
}

// Read-only / inert properties.
- (BOOL)canCheckForUpdates          { return NO; }
- (BOOL)sessionInProgress           { return NO; }
- (BOOL)allowsAutomaticUpdates      { return NO; }
- (NSURL *)feedURL                  { return _feedURL; }
- (NSBundle *)hostBundle             { return _hostBundle ?: [NSBundle mainBundle]; }
- (NSDate *)lastUpdateCheckDate      { return nil; }
- (NSArray<NSDictionary<NSString *, NSString *> *> *)systemProfileArray { return @[]; }

// Settings writes are ignored; reads answer NO or a very long interval so a
// host computing "next check" never schedules anything.
- (BOOL)automaticallyChecksForUpdates { return NO; }
- (void)setAutomaticallyChecksForUpdates:(BOOL)value
{
    STUB_LOG(@"setAutomaticallyChecksForUpdates:%d -- ignored", value);
}

- (BOOL)automaticallyDownloadsUpdates { return NO; }
- (void)setAutomaticallyDownloadsUpdates:(BOOL)value
{
    STUB_LOG(@"setAutomaticallyDownloadsUpdates:%d -- ignored", value);
}

- (NSTimeInterval)updateCheckInterval
{
    // ~10 years: hosts computing "next check = last check + interval" give up.
    return 10.0 * 365.0 * 24.0 * 3600.0;
}

- (void)setUpdateCheckInterval:(NSTimeInterval)interval
{
    STUB_LOG(@"setUpdateCheckInterval:%f -- ignored", interval);
}

- (BOOL)sendsSystemProfile { return NO; }
- (void)setSendsSystemProfile:(BOOL)value
{
    STUB_LOG(@"setSendsSystemProfile:%d -- ignored", value);
}

- (NSString *)userAgentString { return _userAgentString ?: @""; }
- (void)setUserAgentString:(NSString *)userAgentString
{
    STUB_LOG(@"setUserAgentString:%@ -- stored, but no request happens", userAgentString);
    _userAgentString = [userAgentString copy];
}

- (NSDictionary<NSString *, NSString *> *)httpHeaders { return _httpHeaders; }
- (void)setHttpHeaders:(NSDictionary<NSString *, NSString *> *)httpHeaders
{
    STUB_LOG(@"setHttpHeaders: -- stored, but no request happens");
    _httpHeaders = [httpHeaders copy];
}

+ (BOOL)automaticallyNotifiesObserversOfAllowsAutomaticUpdates          { return YES; }
+ (BOOL)automaticallyNotifiesObserversOfAutomaticallyChecksForUpdates   { return YES; }
+ (BOOL)automaticallyNotifiesObserversOfAutomaticallyDownloadsUpdates   { return YES; }
+ (BOOL)automaticallyNotifiesObserversOfSendsSystemProfile              { return YES; }
+ (BOOL)automaticallyNotifiesObserversOfUpdateCheckInterval             { return YES; }

+ (NSArray *)keyPathsForValuesAffectingAllowsAutomaticUpdates          { return @[]; }
+ (NSArray *)keyPathsForValuesAffectingAutomaticallyChecksForUpdates    { return @[]; }
+ (NSArray *)keyPathsForValuesAffectingAutomaticallyDownloadsUpdates    { return @[]; }
+ (NSArray *)keyPathsForValuesAffectingSendsSystemProfile               { return @[]; }
+ (NSArray *)keyPathsForValuesAffectingUpdateCheckInterval              { return @[]; }

@end
