//
//  SUStandardVersionComparator.h
//
//  Sparkle's default version comparison.
//  (Real header: Sparkle/SUStandardVersionComparator.h)
//
//  ============================  KILL SWITCH  =============================
//  compareVersion:toVersion: answers NSOrderedSame for any input. A version
//  string from an appcast is not newer than the running build, which is the
//  answer "should we update?" code paths need.
//  =========================================================================
//

#ifndef SPARKLE_STUB_SUSTANDARDVERSIONCOMPARATOR_H
#define SPARKLE_STUB_SUSTANDARDVERSIONCOMPARATOR_H

#import <Foundation/Foundation.h>
#import "SUVersionComparison.h"

NS_ASSUME_NONNULL_BEGIN

@interface SUStandardVersionComparator : NSObject <SUVersionComparison>

+ (SUStandardVersionComparator *)defaultComparator;

/// NSOrderedSame for any input.
- (NSComparisonResult)compareVersion:(NSString *)version toVersion:(NSString *)otherVersion;

- (instancetype)init;

@end

NS_ASSUME_NONNULL_END

#endif /* SPARKLE_STUB_SUSTANDARDVERSIONCOMPARATOR_H */
