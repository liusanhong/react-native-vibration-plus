#import "RNVibration.h"
#import <AudioToolbox/AudioToolbox.h>
#import <UIKit/UIFeedbackGenerator.h>

@implementation RNVibration

RCT_EXPORT_MODULE();

RCT_EXPORT_METHOD(onVibration) {
  if (@available(iOS 13.0, *)) {
    UIImpactFeedbackGenerator *generator = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleRigid];
    [generator prepare];
    [generator impactOccurred];
  } else if (@available(iOS 10.0, *)) {
    UIImpactFeedbackGenerator *generator = [[UIImpactFeedbackGenerator alloc] initWithStyle:UIImpactFeedbackStyleLight];
    [generator prepare];
    [generator impactOccurred];
  } else {
    AudioServicesPlaySystemSound(1519);
  }
}

@end
