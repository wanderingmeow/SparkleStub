//
//  SUUpdatePermissionResponse.m  (stub)
//

#import "SUUpdatePermissionResponse.h"
#import "SparkleStubInternal.h"

@implementation SUUpdatePermissionResponse
{
    BOOL _automaticUpdateChecks;
    NSNumber *_automaticUpdateDownloading;
    BOOL _sendSystemProfile;
}

+ (BOOL)supportsSecureCoding { return YES; }

- (instancetype)initWithAutomaticUpdateChecks:(BOOL)automaticUpdateChecks
                             sendSystemProfile:(BOOL)sendSystemProfile
{
    return [self initWithAutomaticUpdateChecks:automaticUpdateChecks
                  automaticUpdateDownloading:nil
                            sendSystemProfile:sendSystemProfile];
}

- (instancetype)initWithAutomaticUpdateChecks:(BOOL)automaticUpdateChecks
                  automaticUpdateDownloading:(NSNumber *)automaticUpdateDownloading
                            sendSystemProfile:(BOOL)sendSystemProfile
{
    STUB_LOG_SEL();
    self = [super init];
    if (self) {
        _automaticUpdateChecks = automaticUpdateChecks;
        _automaticUpdateDownloading = [automaticUpdateDownloading copy];
        _sendSystemProfile = sendSystemProfile;
    }
    return self;
}

- (instancetype)initWithCoder:(NSCoder *)coder
{
    self = [super init];
    if (self) {
        _automaticUpdateChecks = NO;
        _automaticUpdateDownloading = nil;
        _sendSystemProfile = NO;
    }
    return self;
}

- (void)encodeWithCoder:(NSCoder *)coder {}

- (BOOL)automaticUpdateChecks      { return _automaticUpdateChecks; }
- (NSNumber *)automaticUpdateDownloading { return _automaticUpdateDownloading; }
- (BOOL)sendSystemProfile          { return _sendSystemProfile; }

@end
