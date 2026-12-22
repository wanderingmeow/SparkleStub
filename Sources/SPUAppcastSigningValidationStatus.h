//
//  SPUAppcastSigningValidationStatus.h  (stub)
//
//  Appcast signature validation status.  The stub never validates anything,
//  so the value it reports is "skipped".
//  (Real header: Sparkle/SPUAppcastSigningValidationStatus.h)
//

#ifndef SPARKLE_STUB_SPUAPPCASTSIGNINGVALIDATIONSTATUS_H
#define SPARKLE_STUB_SPUAPPCASTSIGNINGVALIDATIONSTATUS_H

#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, SPUAppcastSigningValidationStatus) {
    SPUAppcastSigningValidationStatusSkipped = 0,
    SPUAppcastSigningValidationStatusSucceeded,
    SPUAppcastSigningValidationStatusFailed,
};

#endif /* SPARKLE_STUB_SPUAPPCASTSIGNINGVALIDATIONSTATUS_H */
