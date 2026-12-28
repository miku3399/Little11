#import <UIKit/UIKit.h>
#import "DeviceCheck.h"

static CGFloat const kIPad9RoundCornerRadius = 19.0;

@interface _UIRootWindow : UIView
@property (nonatomic, assign, setter=_setContinuousCornerRadius:)
    double _continuousCornerRadius;
@end

%group iPad9SpringBoard

%hook _UIRootWindow
- (void)layoutSubviews {
    %orig;

    self.clipsToBounds = YES;
    self._continuousCornerRadius = kIPad9RoundCornerRadius;
}
%end

%hook SBReachabilityBackgroundView
- (double)_displayCornerRadius {
    return kIPad9RoundCornerRadius;
}
%end

%end

%ctor {
    @autoreleasepool {
        if (iPad9RoundIsSupportedDevice()) {
            %init(iPad9SpringBoard);
        }
    }
}
