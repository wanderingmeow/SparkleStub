//
//  SUAppcastItem.h
//
//  One <item> of an appcast.
//  (Real header: Sparkle/SUAppcastItem.h)
//
//  Telegram imports this class (its binary carries SUAppcastItem in metadata
//  and sends it getters), so it must exist as a real class and answer with
//  neutral values.  The stub creates no items through parsing, so this class
//  mostly serves as a type; the deprecated initializers still accept a
//  dictionary so callers do not get nil.
//

#ifndef SPARKLE_STUB_SUAPPCASTITEM_H
#define SPARKLE_STUB_SUAPPCASTITEM_H

#import <Foundation/Foundation.h>
#import "SPUAppcastSigningValidationStatus.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUAppcastItem : NSObject <NSSecureCoding>

+ (instancetype)emptyAppcastItem;
+ (BOOL)supportsSecureCoding;

- (nullable instancetype)initWithDictionary:(NSDictionary *)dict;
- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                              failureReason:(NSString *_Nullable __autoreleasing *_Nullable)error;
- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                             relativeToURL:(nullable NSURL *)appcastURL
                              failureReason:(NSString *_Nullable __autoreleasing *_Nullable)error;
- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                             relativeToURL:(nullable NSURL *)appcastURL
                              stateResolver:(nullable id)stateResolver
                     signingValidationStatus:(SPUAppcastSigningValidationStatus)signingValidationStatus
                              failureReason:(NSString *_Nullable __autoreleasing *_Nullable)error;
- (nullable instancetype)initWithDictionary:(NSDictionary *)dict
                             relativeToURL:(nullable NSURL *)appcastURL
                              stateResolver:(nullable id)stateResolver
                              resolvedState:(nullable id)resolvedState
                     signingValidationStatus:(SPUAppcastSigningValidationStatus)signingValidationStatus
                              failureReason:(NSString *_Nullable __autoreleasing *_Nullable)error;

- (instancetype)initWithCoder:(NSCoder *)coder;
- (void)encodeWithCoder:(NSCoder *)coder;

@property (nonatomic, copy, readonly) NSString *versionString;
@property (nonatomic, copy, readonly) NSString *displayVersionString;
@property (nonatomic, readonly, nullable) NSURL *fileURL;
@property (nonatomic, readonly) uint64_t contentLength;
@property (nonatomic, readonly, nullable) NSURL *infoURL;
@property (nonatomic, getter=isInformationOnlyUpdate, readonly) BOOL informationOnlyUpdate;
@property (nonatomic, copy, readonly, nullable) NSString *title;
@property (nonatomic, copy, readonly, nullable) NSString *dateString;
@property (nonatomic, copy, readonly, nullable) NSDate *date;
@property (nonatomic, readonly, nullable) NSURL *releaseNotesURL;
@property (nonatomic, copy, readonly, nullable) NSString *itemDescription;
@property (nonatomic, readonly, nullable) NSString *itemDescriptionFormat;
@property (nonatomic, readonly, nullable) NSURL *fullReleaseNotesURL;
@property (nonatomic, copy, readonly, nullable) NSString *minimumSystemVersion;
@property (nonatomic, readonly) BOOL minimumOperatingSystemVersionIsOK;
@property (nonatomic, copy, readonly, nullable) NSString *minimumUpdateVersion;
@property (nonatomic, readonly) BOOL minimumUpdateVersionIsOK;
@property (nonatomic, copy, readonly, nullable) NSString *maximumSystemVersion;
@property (nonatomic, readonly) BOOL maximumOperatingSystemVersionIsOK;
@property (nonatomic, copy, readonly) NSSet<NSString *> *hardwareRequirements;
@property (nonatomic, readonly) BOOL arm64HardwareRequirementIsOK;
@property (nonatomic, copy, readonly, nullable) NSString *channel;
@property (nonatomic, copy, readonly) NSString *installationType;
@property (nonatomic, readonly) SPUAppcastSigningValidationStatus signingValidationStatus;
@property (nonatomic, copy, readonly, nullable) NSNumber *phasedRolloutInterval;
@property (nonatomic, copy, readonly, nullable) NSString *minimumAutoupdateVersion;
@property (nonatomic, getter=isMajorUpgrade, readonly) BOOL majorUpgrade;
@property (nonatomic, readonly, nullable) NSString *ignoreSkippedUpgradesBelowVersion;
@property (nonatomic, getter=isCriticalUpdate, readonly) BOOL criticalUpdate;
@property (nonatomic, copy, readonly, nullable) NSString *osString;
@property (nonatomic, getter=isMacOsUpdate, readonly) BOOL macOsUpdate;
@property (nonatomic, copy, readonly, nullable) NSDictionary<NSString *, SUAppcastItem *> *deltaUpdates;
@property (nonatomic, readonly, nullable) NSNumber *deltaFromSparkleExecutableSize;
@property (nonatomic, readonly, nullable) NSSet<NSString *> *deltaFromSparkleLocales;
@property (nonatomic, getter=isDeltaUpdate, readonly) BOOL deltaUpdate;
@property (nonatomic, readonly, copy) NSDictionary *propertiesDictionary;
@property (nonatomic, readonly, nullable) id signatures;
@property (nonatomic, readonly, nullable) id releaseNotesSignatures;
@property (nonatomic, readonly) uint64_t releaseNotesContentLength;

@end

NS_ASSUME_NONNULL_END

#endif /* SPARKLE_STUB_SUAPPCASTITEM_H */
