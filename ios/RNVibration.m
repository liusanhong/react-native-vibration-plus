#import "RNVibration.h"
#import <AudioToolbox/AudioToolbox.h>
#import <UIKit/UIFeedbackGenerator.h>

@implementation RNVibration

RCT_EXPORT_MODULE();

RCT_EXPORT_METHOD(onVibration) {
  [self hapticWithType:@"light"];
}

RCT_EXPORT_METHOD(hapticWithType:(NSString *)type) {
  if (@available(iOS 10.0, *)) {
    if ([type isEqualToString:@"success"]) {
      UINotificationFeedbackGenerator *gen = [[UINotificationFeedbackGenerator alloc] init];
      [gen prepare];
      [gen notificationOccurred:UINotificationFeedbackTypeSuccess];
    } else if ([type isEqualToString:@"warning"]) {
      UINotificationFeedbackGenerator *gen = [[UINotificationFeedbackGenerator alloc] init];
      [gen prepare];
      [gen notificationOccurred:UINotificationFeedbackTypeWarning];
    } else if ([type isEqualToString:@"error"]) {
      UINotificationFeedbackGenerator *gen = [[UINotificationFeedbackGenerator alloc] init];
      [gen prepare];
      [gen notificationOccurred:UINotificationFeedbackTypeError];
    } else if ([type isEqualToString:@"selection"]) {
      UISelectionFeedbackGenerator *gen = [[UISelectionFeedbackGenerator alloc] init];
      [gen prepare];
      [gen selectionChanged];
    } else {
      UIImpactFeedbackStyle style = UIImpactFeedbackStyleLight;
      if ([type isEqualToString:@"medium"]) {
        style = UIImpactFeedbackStyleMedium;
      } else if ([type isEqualToString:@"heavy"]) {
        style = UIImpactFeedbackStyleHeavy;
      }
      UIImpactFeedbackGenerator *gen = [[UIImpactFeedbackGenerator alloc] initWithStyle:style];
      [gen prepare];
      [gen impactOccurred];
    }
  } else {
    AudioServicesPlaySystemSound(1519);
  }
}

@end
