//
//  SPUUpdaterDelegate.h  (stub)
//
//  All delegate methods are optional, as in Sparkle 2.x.  The stub never
//  invokes any of them; the protocol exists so Sparkle's public API surface
//  is represented and so host code compiled against the real headers keeps
//  the same declarations.
//  (Real header: Sparkle/SPUUpdaterDelegate.h)
//

#ifndef SPARKLE_STUB_SPUUPDATERDELEGATE_H
#define SPARKLE_STUB_SPUUPDATERDELEGATE_H

#import <Foundation/Foundation.h>
#import "SPUUpdateCheck.h"
#import "SPUUserUpdateState.h"

NS_ASSUME_NONNULL_BEGIN

@protocol SUVersionComparison;
@class SPUUpdater, SUAppcast, SUAppcastItem;

@protocol SPUUpdaterDelegate <NSObject>
@optional

- (BOOL)updater:(SPUUpdater *)updater
    mayPerformUpdateCheck:(SPUUpdateCheck)updateCheck
                    error:(NSError *__autoreleasing *_Nullable)error;
- (NSSet<NSString *> *)allowedChannelsForUpdater:(SPUUpdater *)updater;
- (nullable NSString *)feedURLStringForUpdater:(SPUUpdater *)updater;
- (NSArray<NSDictionary<NSString *, NSString *> *> *)feedParametersForUpdater:(SPUUpdater *)updater
                                                        sendingSystemProfile:(BOOL)sendingProfile;
- (BOOL)updaterShouldPromptForPermissionToCheckForUpdates:(SPUUpdater *)updater;
- (nullable NSArray<NSString *> *)allowedSystemProfileKeysForUpdater:(SPUUpdater *)updater;
- (void)updater:(SPUUpdater *)updater didFinishLoadingAppcast:(SUAppcast *)appcast;
- (void)updater:(SPUUpdater *)updater didFindValidUpdate:(SUAppcastItem *)item;
- (void)updaterDidNotFindUpdate:(SPUUpdater *)updater error:(NSError *)error;
- (void)updaterDidNotFindUpdate:(SPUUpdater *)updater;
- (nullable SUAppcastItem *)bestValidUpdateInAppcast:(SUAppcast *)appcast forUpdater:(SPUUpdater *)updater;
- (BOOL)updater:(SPUUpdater *)updater
    shouldProceedWithUpdate:(SUAppcastItem *)updateItem
                   updateCheck:(SPUUpdateCheck)updateCheck
                         error:(NSError *__autoreleasing *_Nullable)error;
- (void)updater:(SPUUpdater *)updater
    userDidMakeChoice:(SPUUserUpdateChoice)choice
             forUpdate:(SUAppcastItem *)updateItem
                 state:(SPUUserUpdateState *)state;
- (BOOL)updater:(SPUUpdater *)updater shouldDownloadReleaseNotesForUpdate:(SUAppcastItem *)updateItem;
- (void)updater:(SPUUpdater *)updater willDownloadUpdate:(SUAppcastItem *)item withRequest:(NSMutableURLRequest *)request;
- (void)updater:(SPUUpdater *)updater didDownloadUpdate:(SUAppcastItem *)item;
- (void)updater:(SPUUpdater *)updater failedToDownloadUpdate:(SUAppcastItem *)item error:(NSError *)error;
- (void)userDidCancelDownload:(SPUUpdater *)updater;
- (void)updater:(SPUUpdater *)updater willExtractUpdate:(SUAppcastItem *)item;
- (void)updater:(SPUUpdater *)updater didExtractUpdate:(SUAppcastItem *)item;
- (void)updater:(SPUUpdater *)updater willInstallUpdate:(SUAppcastItem *)item;
- (BOOL)updater:(SPUUpdater *)updater
    shouldPostponeRelaunchForUpdate:(SUAppcastItem *)item
                 untilInvokingBlock:(void (^)(void))installHandler;
- (BOOL)updaterShouldRelaunchApplication:(SPUUpdater *)updater;
- (void)updaterWillRelaunchApplication:(SPUUpdater *)updater;
- (nullable id<SUVersionComparison>)versionComparatorForUpdater:(SPUUpdater *)updater;
- (void)updater:(SPUUpdater *)updater willScheduleUpdateCheckAfterDelay:(NSTimeInterval)delay;
- (void)updaterWillNotScheduleUpdateCheck:(SPUUpdater *)updater;
- (nullable NSString *)decryptionPasswordForUpdater:(SPUUpdater *)updater;
- (BOOL)updater:(SPUUpdater *)updater
    willInstallUpdateOnQuit:(SUAppcastItem *)item
    immediateInstallationBlock:(void (^)(void))immediateInstallHandler;
- (void)updater:(SPUUpdater *)updater didAbortWithError:(NSError *)error;
- (void)updater:(SPUUpdater *)updater
    didFinishUpdateCycleForUpdateCheck:(SPUUpdateCheck)updateCheck
                                 error:(nullable NSError *)error;
- (BOOL)updaterMayCheckForUpdates:(SPUUpdater *)updater;
- (void)updater:(SPUUpdater *)updater userDidSkipThisVersion:(SUAppcastItem *)item;

@end

NS_ASSUME_NONNULL_END

#endif /* SPARKLE_STUB_SPUUPDATERDELEGATE_H */
