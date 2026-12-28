#import <UIKit/UIKit.h>
#import "DeviceCheck.h"

static CGFloat const kIPad9RoundCornerRadius = 19.0;

%group iPad9UIKit

%hook UITraitCollection
- (CGFloat)displayCornerRadius {
    return kIPad9RoundCornerRadius;
}
%end

%end

%ctor {
    @autoreleasepool {
        if (iPad9RoundIsSupportedDevice()) {
            %init(iPad9UIKit);
        }
    }
}
