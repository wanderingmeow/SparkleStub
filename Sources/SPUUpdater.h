//
//  SPUUpdater.h
//
//  The Sparkle 2.x updater façade.
//  (Real header: Sparkle/SPUUpdater.h)
//
//  Telegram 13.5 imports SPUUpdater.  The stub provides every method the
//  shipped binary defines on the class, with matching type encodings, but
//  performs no checks, downloads nothing, displays nothing and calls none of
//  its delegate or user-driver callbacks.
//
//  STUB BEHAVIOUR: startUpdater: reports success (so the host proceeds
//  normally), canCheckForUpdates/sessionInProgress stay NO, and the automatic
//  check settings read as NO whatever the host writes.
//

#ifndef SPARKLE_STUB_SPUUPDATER_H
#define SPARKLE_STUB_SPUUPDATER_H

#import <Foundation/Foundation.h>
#import "SPUUpdaterDelegate.h"
#import "SPUUserDriver.h"

NS_ASSUME_NONNULL_BEGIN

// Private protocols SPUUpdater conforms to in the shipped binary.  The stub
// keeps the conformance metadata so apidiff matches; no methods are needed.
@protocol SPUUpdaterCycleDelegate <NSObject>
@end

@protocol SPUUpdaterTimerDelegate <NSObject>
@end

@interface SPUUpdater : NSObject <SPUUpdaterCycleDelegate, SPUUpdaterTimerDelegate>

- (instancetype)initWithHostBundle:(NSBundle *)hostBundle
                 applicationBundle:(NSBundle *)applicationBundle
                        userDriver:(nullable id<SPUUserDriver>)userDriver
                          delegate:(nullable id<SPUUpdaterDelegate>)delegate;

- (instancetype)init;
- (instancetype)initForBundle:(NSBundle *)bundle;

/// Starts nothing; clears *error and returns YES.
- (BOOL)startUpdater:(NSError *__autoreleasing *_Nullable)error;

- (void)checkForUpdates;                  // no-op
- (void)checkForUpdatesInBackground;      // no-op
- (void)checkForUpdateInformation;         // no-op
- (void)resetUpdateCycle;                 // no-op
- (void)resetUpdateCycleAfterShortDelay;  // no-op

- (void)cancelNextUpdateCycle;
- (void)updaterTimerDidFire;
- (void)updateAutomaticCheckSettingChanged:(id)notification;
- (void)setCanCheckForUpdates:(BOOL)canCheckForUpdates;
- (void)setSessionInProgress:(BOOL)sessionInProgress;

- (nullable NSURL *)clearFeedURLFromUserDefaults;
- (void)setFeedURL:(nullable NSURL *)feedURL;

@property (nonatomic, readonly) BOOL canCheckForUpdates;
@property (nonatomic, readonly) BOOL sessionInProgress;
@property (nonatomic) BOOL automaticallyChecksForUpdates;
@property (nonatomic) NSTimeInterval updateCheckInterval;
@property (nonatomic) BOOL automaticallyDownloadsUpdates;
@property (nonatomic, readonly) BOOL allowsAutomaticUpdates;
@property (nonatomic, readonly, nullable) NSURL *feedURL;
@property (nonatomic, readonly) NSBundle *hostBundle;
@property (nonatomic, copy) NSString *userAgentString;
@property (nonatomic, copy, nullable) NSDictionary<NSString *, NSString *> *httpHeaders;
@property (nonatomic) BOOL sendsSystemProfile;
@property (nonatomic, readonly, copy, nullable) NSDate *lastUpdateCheckDate;
@property (nonatomic, readonly, copy) NSArray<NSDictionary<NSString *, NSString *> *> *systemProfileArray;

+ (BOOL)automaticallyNotifiesObserversOfAllowsAutomaticUpdates;
+ (BOOL)automaticallyNotifiesObserversOfAutomaticallyChecksForUpdates;
+ (BOOL)automaticallyNotifiesObserversOfAutomaticallyDownloadsUpdates;
+ (BOOL)automaticallyNotifiesObserversOfSendsSystemProfile;
+ (BOOL)automaticallyNotifiesObserversOfUpdateCheckInterval;
+ (NSArray *)keyPathsForValuesAffectingAllowsAutomaticUpdates;
+ (NSArray *)keyPathsForValuesAffectingAutomaticallyChecksForUpdates;
+ (NSArray *)keyPathsForValuesAffectingAutomaticallyDownloadsUpdates;
+ (NSArray *)keyPathsForValuesAffectingSendsSystemProfile;
+ (NSArray *)keyPathsForValuesAffectingUpdateCheckInterval;

@end

NS_ASSUME_NONNULL_END

#endif /* SPARKLE_STUB_SPUUPDATER_H */
