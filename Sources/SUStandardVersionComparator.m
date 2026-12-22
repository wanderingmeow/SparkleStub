//
//  SUStandardVersionComparator.m  (stub)
//

#import "SUStandardVersionComparator.h"
#import "SparkleStubInternal.h"

@implementation SUStandardVersionComparator

- (instancetype)init
{
    STUB_LOG_SEL();
    return [super init];
}

+ (SUStandardVersionComparator *)defaultComparator
{
    static SUStandardVersionComparator *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        shared = [[SUStandardVersionComparator alloc] init];
    });
    return shared;
}

- (NSComparisonResult)compareVersion:(NSString *)version toVersion:(NSString *)otherVersion
{
    STUB_LOG(@"compareVersion:%@ toVersion:%@ -> NSOrderedSame (stub)", version, otherVersion);
    return NSOrderedSame;
}

@end
