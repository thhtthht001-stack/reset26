#import <UIKit/UIKit.h>

// Runtime settings. Edit this plist on the device to change the stretched
// resolution without rebuilding the tweak:
//   /var/jb/Library/Preferences/com.sourceloc.pubgstretch.plist
static NSString *const kPrefsPath = @"/var/jb/Library/Preferences/com.sourceloc.pubgstretch.plist";

static double PrefDouble(NSString *key, double fallback) {
    NSDictionary *prefs = [NSDictionary dictionaryWithContentsOfFile:kPrefsPath];
    id value = prefs[key];
    if ([value respondsToSelector:@selector(doubleValue)]) {
        double number = [value doubleValue];
        if (number > 0) return number;
    }
    return fallback;
}

static CGRect StretchBounds(void) {
    return CGRectMake(0, 0, PrefDouble(@"width", 540), PrefDouble(@"height", 1080));
}

static CGFloat StretchScale(void) {
    return PrefDouble(@"scale", 3);
}

static BOOL IsMain(UIScreen *screen) {
    return screen == [UIScreen mainScreen];
}

%hook UIScreen

- (CGRect)bounds {
    if (IsMain(self)) return StretchBounds();
    return %orig;
}

- (CGRect)applicationFrame {
    if (IsMain(self)) return StretchBounds();
    return %orig;
}

- (CGFloat)scale {
    if (IsMain(self)) return StretchScale();
    return %orig;
}

- (CGRect)nativeBounds {
    if (IsMain(self)) {
        CGRect bounds = StretchBounds();
        CGFloat scale = StretchScale();
        return CGRectMake(0, 0, bounds.size.width * scale, bounds.size.height * scale);
    }
    return %orig;
}

%end
