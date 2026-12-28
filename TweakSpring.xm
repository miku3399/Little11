#import <UIKit/UIKit.h>
#import "DeviceCheck.h"
#import "CornerRadius.h"

@interface _UIRootWindow : UIView
@property (nonatomic, assign, setter=_setContinuousCornerRadius:)
    double _continuousCornerRadius;
@end

%group iPad9SpringBoard

%hook _UIRootWindow
- (void)layoutSubviews {
    %orig;

    self._continuousCornerRadius = iPad9RoundCurrentRadius();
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
