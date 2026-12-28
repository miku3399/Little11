#import <UIKit/UIKit.h>
#import "DeviceCheck.h"
#import "CornerRadius.h"

%group iPad9UIKit

%hook UITraitCollection
- (CGFloat)displayCornerRadius {
    if (iPad9RoundIsSupportedDevice()) {
        return iPad9RoundCurrentRadius();
    }
    return %orig;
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
