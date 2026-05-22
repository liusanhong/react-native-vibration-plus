import { NativeModules, Platform, Vibration } from 'react-native';

const { RNVibration } = NativeModules;

export type HapticType = 'light' | 'medium' | 'heavy' | 'success' | 'warning' | 'error' | 'selection';

const androidPatterns: Record<HapticType, number | number[]> = {
  selection: 10,
  light: 20,
  medium: 40,
  heavy: 80,
  success: [30, 50, 30],
  warning: [60, 40, 60],
  error: [100, 50, 100],
};

export const haptic = (type: HapticType = 'light') => {
  try {
    if (Platform.OS === 'android') {
      Vibration.vibrate(androidPatterns[type]);
    } else if (Platform.OS === 'ios') {
      RNVibration?.hapticWithType(type);
    }
  } catch (e) {
    console.log(e);
  }
};

export const onVibration = (onlyAndroid = false) => {
  if (onlyAndroid && Platform.OS !== 'android') {
    return;
  }
  haptic('light');
};

export default { onVibration, haptic };
