#import <UIKit/UIKit.h>
#import "DeviceCheck.h"

static CGFloat const kIPad9RoundCornerRadius = 19.0;

@interface _UIRootWindow : UIView
@property (nonatomic, assign, setter=_setContinuousCornerRadius:)
    double _continuousCornerRadius;
@end

%group iPad9UIKit

%hook _UIRootWindow
- (void)layoutSubviews {
    %orig;

    // Visual clipping only. Do not change the app's iPad layout geometry.
    self._continuousCornerRadius = kIPad9RoundCornerRadius;
    self.clipsToBounds = YES;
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
