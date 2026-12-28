#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

static NSString * const kIPad9RoundPreferencesPath =
    @"/var/mobile/Library/Preferences/com.miku3399.ipad9round.plist";

static CGFloat iPad9RoundCurrentRadius(void) {
    NSDictionary *settings = [NSDictionary dictionaryWithContentsOfFile:kIPad9RoundPreferencesPath];
    NSNumber *value = settings[@"cornerRadius"];
    CGFloat radius = value ? value.doubleValue : 19.0;
    return MAX(0.0, MIN(60.0, radius));
}
