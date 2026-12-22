//
//  SUAppcastItem.m  (stub)
//

#import "SUAppcastItem.h"
#import "SparkleStubInternal.h"

@implementation SUAppcastItem
{
    NSDictionary *_propertiesDictionary;
    NSString *_versionString;
    NSString *_displayVersionString;
    NSURL *_fileURL;
    uint64_t _contentLength;
    NSURL *_infoURL;
    NSString *_title;
    NSString *_dateString;
    NSDate *_date;
    NSURL *_releaseNotesURL;
    NSString *_itemDescription;
    NSString *_itemDescriptionFormat;
    NSURL *_fullReleaseNotesURL;
    NSString *_minimumSystemVersion;
    NSString *_minimumUpdateVersion;
    NSString *_maximumSystemVersion;
    NSSet<NSString *> *_hardwareRequirements;
    NSString *_channel;
    NSString *_installationType;
    SPUAppcastSigningValidationStatus _signingValidationStatus;
    NSNumber *_phasedRolloutInterval;
    NSString *_minimumAutoupdateVersion;
    NSString *_ignoreSkippedUpgradesBelowVersion;
    NSString *_osString;
    NSDictionary *_deltaUpdates;
    NSNumber *_deltaFromSparkleExecutableSize;
    NSSet<NSString *> *_deltaFromSparkleLocales;
    id _signatures;
    id _releaseNotesSignatures;
    uint64_t _releaseNotesContentLength;
}

+ (BOOL)supportsSecureCoding { return YES; }

+ (instancetype)emptyAppcastItem
{
    return [[self alloc] initWithDictionary:@{} failureReason:NULL];
}

- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
{
    return [self initWithDictionary:dict failureReason:NULL];
}

- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                              failureReason:(NSString *__autoreleasing *)failureReason
{
    STUB_LOG_SEL();
    if (failureReason != NULL) {
        *failureReason = nil;
    }
    return [self initWithDictionary:dict relativeToURL:nil failureReason:failureReason];
}

- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                             relativeToURL:(NSURL *)appcastURL
                              failureReason:(NSString *__autoreleasing *)failureReason
{
    return [self initWithDictionary:dict
                        relativeToURL:appcastURL
                        stateResolver:nil
             signingValidationStatus:SPUAppcastSigningValidationStatusSkipped
                        failureReason:failureReason];
}

- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                             relativeToURL:(NSURL *)appcastURL
                              stateResolver:(id)stateResolver
                     signingValidationStatus:(SPUAppcastSigningValidationStatus)signingValidationStatus
                              failureReason:(NSString *__autoreleasing *)failureReason
{
    return [self initWithDictionary:dict
                        relativeToURL:appcastURL
                        stateResolver:stateResolver
                        resolvedState:nil
             signingValidationStatus:signingValidationStatus
                        failureReason:failureReason];
}

- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                             relativeToURL:(NSURL *)appcastURL
                              stateResolver:(id)stateResolver
                              resolvedState:(id)resolvedState
                     signingValidationStatus:(SPUAppcastSigningValidationStatus)signingValidationStatus
                              failureReason:(NSString *__autoreleasing *)failureReason
{
    STUB_LOG_SEL();
    self = [super init];
    if (self) {
        if (failureReason != NULL) {
            *failureReason = nil;
        }
        NSDictionary *d = [dict isKindOfClass:[NSDictionary class]] ? [dict copy] : @{};
        _propertiesDictionary = d;
        _versionString = [d[@"sparkle:version"] copy];
        _displayVersionString = [d[@"sparkle:shortVersionString"] copy] ?: _versionString;
        _title = [d[@"title"] copy];
        _dateString = [d[@"pubDate"] copy];
        _itemDescription = [d[@"sparkle:releaseNotesLink"] copy];
        _osString = [d[@"sparkle:os"] copy];
        _channel = [d[@"sparkle:channel"] copy];
        _installationType = [d[@"sparkle:installerKind"] copy] ?: @"application";
        _minimumSystemVersion = [d[@"sparkle:minimumSystemVersion"] copy];
        _maximumSystemVersion = [d[@"sparkle:maximumSystemVersion"] copy];
        _minimumUpdateVersion = [d[@"sparkle:minimumUpdateVersion"] copy];
        _minimumAutoupdateVersion = [d[@"sparkle:minimumAutoupdateVersion"] copy];
        _ignoreSkippedUpgradesBelowVersion = [d[@"sparkle:ignoreSkippedUpgradesBelowVersion"] copy];
        id enclosure = d[@"enclosure"];
        if ([enclosure isKindOfClass:[NSDictionary class]]) {
            _deltaUpdates = [enclosure copy];
        }
        _signingValidationStatus = signingValidationStatus;
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    if (self) {
        _propertiesDictionary = @{};
        _installationType = @"application";
        _signingValidationStatus = SPUAppcastSigningValidationStatusSkipped;
    }
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder {}

// Stored properties
- (NSString *)versionString       { return _versionString ?: @""; }
- (NSString *)displayVersionString { return _displayVersionString ?: _versionString ?: @""; }
- (NSURL *)fileURL                { return _fileURL; }
- (uint64_t)contentLength         { return _contentLength; }
- (NSURL *)infoURL                { return _infoURL; }
- (NSString *)title               { return _title; }
- (NSString *)dateString          { return _dateString; }
- (NSDate *)date                  { return _date; }
- (NSURL *)releaseNotesURL        { return _releaseNotesURL; }
- (NSString *)itemDescription     { return _itemDescription; }
- (NSString *)itemDescriptionFormat { return _itemDescriptionFormat; }
- (NSURL *)fullReleaseNotesURL    { return _fullReleaseNotesURL; }
- (NSString *)minimumSystemVersion { return _minimumSystemVersion; }
- (NSString *)minimumUpdateVersion  { return _minimumUpdateVersion; }
- (NSString *)maximumSystemVersion { return _maximumSystemVersion; }
- (NSSet<NSString *> *)hardwareRequirements { return _hardwareRequirements ?: [NSSet set]; }
- (NSString *)channel             { return _channel; }
- (NSString *)installationType    { return _installationType ?: @"application"; }
- (SPUAppcastSigningValidationStatus)signingValidationStatus { return _signingValidationStatus; }
- (NSNumber *)phasedRolloutInterval { return _phasedRolloutInterval; }
- (NSString *)minimumAutoupdateVersion { return _minimumAutoupdateVersion; }
- (NSString *)ignoreSkippedUpgradesBelowVersion { return _ignoreSkippedUpgradesBelowVersion; }
- (NSString *)osString            { return _osString; }
- (NSDictionary<NSString *, SUAppcastItem *> *)deltaUpdates {
    return (NSDictionary<NSString *, SUAppcastItem *> *)_deltaUpdates;
}
- (NSNumber *)deltaFromSparkleExecutableSize { return _deltaFromSparkleExecutableSize; }
- (NSSet<NSString *> *)deltaFromSparkleLocales { return _deltaFromSparkleLocales; }
- (NSDictionary *)propertiesDictionary { return _propertiesDictionary ?: @{}; }
- (id)signatures                  { return _signatures; }
- (id)releaseNotesSignatures      { return _releaseNotesSignatures; }
- (uint64_t)releaseNotesContentLength { return _releaseNotesContentLength; }

// Derived state: an item the stub did not produce reports no update.
- (BOOL)isInformationOnlyUpdate                 { return NO; }
- (BOOL)minimumOperatingSystemVersionIsOK      { return NO; }
- (BOOL)minimumUpdateVersionIsOK               { return NO; }
- (BOOL)maximumOperatingSystemVersionIsOK      { return NO; }
- (BOOL)arm64HardwareRequirementIsOK            { return NO; }
- (BOOL)isMajorUpgrade                         { return NO; }
- (BOOL)isCriticalUpdate                        { return NO; }
- (BOOL)isMacOsUpdate                          { return NO; }
- (BOOL)isDeltaUpdate                          { return NO; }

@end
