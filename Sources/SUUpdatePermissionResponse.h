//
//  SUUpdatePermissionResponse.h
//
//  The reply to a permission request for automatic update checks.
//  (Real header: Sparkle/SUUpdatePermissionResponse.h)
//
//  STUB BEHAVIOUR: plain storage; nothing is persisted and no permission
//  prompt is ever shown by the stub.
//

#ifndef SPARKLE_STUB_SUUPDATEPERMISSIONRESPONSE_H
#define SPARKLE_STUB_SUUPDATEPERMISSIONRESPONSE_H

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface SUUpdatePermissionResponse : NSObject <NSSecureCoding>

- (instancetype)initWithAutomaticUpdateChecks:(BOOL)automaticUpdateChecks
                             sendSystemProfile:(BOOL)sendSystemProfile;
- (instancetype)initWithAutomaticUpdateChecks:(BOOL)automaticUpdateChecks
                        automaticUpdateDownloading:(nullable NSNumber *)automaticUpdateDownloading
                             sendSystemProfile:(BOOL)sendSystemProfile;

+ (BOOL)supportsSecureCoding;

- (instancetype)initWithCoder:(NSCoder *)coder;
- (void)encodeWithCoder:(NSCoder *)coder;

@property (nonatomic, readonly) BOOL automaticUpdateChecks;
@property (nonatomic, readonly, nullable) NSNumber *automaticUpdateDownloading;
@property (nonatomic, readonly) BOOL sendSystemProfile;

@end

NS_ASSUME_NONNULL_END

#endif /* SPARKLE_STUB_SUUPDATEPERMISSIONRESPONSE_H */
