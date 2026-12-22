//
//  SPUUserUpdateState.h  (stub)
//
//  Enums and forward declarations for the user-update callback types.  The
//  stub never reports an update, so SPUUserUpdateState itself is not
//  implemented here.
//  (Real header: Sparkle/SPUUserUpdateState.h)
//

#ifndef SPARKLE_STUB_SPUUSERUPDATESTATE_H
#define SPARKLE_STUB_SPUUSERUPDATESTATE_H

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, SPUUserUpdateChoice) {
    SPUUserUpdateChoiceSkip,
    SPUUserUpdateChoiceInstall,
    SPUUserUpdateChoiceDismiss,
};

typedef NS_ENUM(NSInteger, SPUUserUpdateStage) {
    SPUUserUpdateStageNotDownloaded,
    SPUUserUpdateStageDownloaded,
    SPUUserUpdateStageInstalling
};

@class SPUUserUpdateState;

#endif /* SPARKLE_STUB_SPUUSERUPDATESTATE_H */
