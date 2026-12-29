#import <UIKit/UIKit.h>
#import "DeviceCheck.h"

// iPad 9 display-corner radius in UIKit points.
// This is a corner trait only; it does not change UIScreen.bounds,
// native resolution, scale, orientation, window frames, or safe areas.
static CGFloat const kIPad9DisplayCornerRadius = 19.0;

%group iPad9UIKit

%hook UITraitCollection
- (CGFloat)displayCornerRadius {
    if (iPad9RoundIsSupportedDevice()) {
        return kIPad9DisplayCornerRadius;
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
