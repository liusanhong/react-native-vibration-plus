import { NativeModules, Platform, Vibration } from 'react-native';

const { RNVibration } = NativeModules;

export const onVibration = (onlyAndroid = false) => {
  try {
    if (Platform.OS === 'android') {
      Vibration.vibrate(50);
    } else if (Platform.OS === 'ios') {
      if (!onlyAndroid) {
        RNVibration?.onVibration();
      }
    }
  } catch (e) {
    console.log(e);
  }
};

export default { onVibration };
