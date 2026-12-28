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

    // Only clip the visual corners. Never alter bounds, frame, transform,
    // content scale, safe-area insets, or orientation-dependent geometry.
    self._continuousCornerRadius = kIPad9RoundCornerRadius;
    self.clipsToBounds = YES;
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
