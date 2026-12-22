//
//  SPUUserDriver.h  (stub)
//
//  The user-interaction callback protocol.  The stub never calls any method
//  of a user driver, but Telegram's ExternalUpdateDriver conforms to this
//  protocol, and its binary carries the method encodings.  Declaring the
//  protocol keeps our headers aligned with Sparkle 2.x.
//  (Real header: Sparkle/SPUUserDriver.h)
//

#ifndef SPARKLE_STUB_SPUUSERDRIVER_H
#define SPARKLE_STUB_SPUUSERDRIVER_H

#import <Foundation/Foundation.h>
#import "SPUUserUpdateState.h"

NS_ASSUME_NONNULL_BEGIN

@class SPUUpdatePermissionRequest, SUUpdatePermissionResponse, SUAppcastItem, SPUDownloadData;

@protocol SPUUserDriver <NSObject>

- (void)showUpdatePermissionRequest:(SPUUpdatePermissionRequest *)request
                              reply:(void (^)(SUUpdatePermissionResponse *))reply;
- (void)showUserInitiatedUpdateCheckWithCancellation:(void (^)(void))cancellation;
- (void)showUpdateFoundWithAppcastItem:(SUAppcastItem *)appcastItem
                                 state:(SPUUserUpdateState *)state
                                 reply:(void (^)(SPUUserUpdateChoice))reply;
- (void)showUpdateReleaseNotesWithDownloadData:(SPUDownloadData *)downloadData;
- (void)showUpdateReleaseNotesFailedToDownloadWithError:(NSError *)error;
- (void)showUpdateNotFoundWithError:(NSError *)error acknowledgement:(void (^)(void))acknowledgement;
- (void)showUpdaterError:(NSError *)error acknowledgement:(void (^)(void))acknowledgement;
- (void)showDownloadInitiatedWithCancellation:(void (^)(void))cancellation;
- (void)showDownloadDidReceiveExpectedContentLength:(uint64_t)expectedContentLength;
- (void)showDownloadDidReceiveDataOfLength:(uint64_t)length;
- (void)showDownloadDidStartExtractingUpdate;
- (void)showExtractionReceivedProgress:(double)progress;
- (void)showReadyToInstallAndRelaunch:(void (^)(SPUUserUpdateChoice))reply;
- (void)showInstallingUpdateWithApplicationTerminated:(BOOL)applicationTerminated
                         retryTerminatingApplication:(void (^)(void))retryTerminatingApplication;
- (void)showUpdateInstalledAndRelaunched:(BOOL)relaunched acknowledgement:(void (^)(void))acknowledgement;
- (void)dismissUpdateInstallation;

@optional

- (void)showUpdateInFocus;
- (void)showUpdateNotFoundWithAcknowledgement:(void (^)(void))acknowledgement;
- (void)showUpdateInstallationDidFinishWithAcknowledgement:(void (^)(void))acknowledgement;
- (void)dismissUserInitiatedUpdateCheck;
- (void)showInstallingUpdate;
- (void)showSendingTerminationSignal;
- (void)showInstallingUpdateWithApplicationTerminated:(BOOL)applicationTerminated;

@end

NS_ASSUME_NONNULL_END

#endif /* SPARKLE_STUB_SPUUSERDRIVER_H */
