#import <UIKit/UIKit.h>

static BOOL didOpenChannel = NO;

%ctor {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (didOpenChannel) return;
        didOpenChannel = YES;

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            NSURL *url = [NSURL URLWithString:@"https://t.me/seercheatz"];
            UIApplication *app = [UIApplication sharedApplication];

            if ([app canOpenURL:url]) {
                if (@available(iOS 10.0, *)) {
                    [app openURL:url options:@{} completionHandler:nil];
                } else {
                    [app openURL:url];
                }
            }
        });
    });
}
