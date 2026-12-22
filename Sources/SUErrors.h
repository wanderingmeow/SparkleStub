//
//  SUErrors.h  (stub)
//
//  Public error-domain constant exported by Sparkle.  Telegram's binary
//  imports _SUSparkleErrorDomain as a weak symbol and dereferences it at
//  startup; exporting it here is what keeps dyld from binding it to NULL.
//

#ifndef SPARKLE_STUB_SUERRORS_H
#define SPARKLE_STUB_SUERRORS_H

#import <Foundation/Foundation.h>

extern NSString *const SUSparkleErrorDomain;

#endif /* SPARKLE_STUB_SUERRORS_H */
