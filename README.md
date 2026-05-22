# react-native-vibration

震动反馈组件，提供统一的震动 API。

## 安装

```bash
npm install react-native-vibration
```

iOS 需要执行 pod install：

```bash
cd ios && pod install
```

## 使用

```typescript
import { onVibration } from 'react-native-vibration';

// 触发震动
onVibration();

// 仅在 Android 触发震动，iOS 跳过
onVibration(true);
```

## API

### `onVibration(onlyAndroid?)`

| 参数 | 类型 | 默认值 | 说明 |
|------|------|--------|------|
| onlyAndroid | boolean | false | 为 true 时仅 Android 触发震动，iOS 不执行 |

## 实现原理

- **Android**：使用 React Native 内置的 `Vibration.vibrate(50)` 触发 50ms 震动
- **iOS**：通过原生模块调用 `UIImpactFeedbackGenerator`，iOS 13+ 使用 Rigid 风格，iOS 10-12 使用 Light 风格，更低版本降级使用 `AudioServicesPlaySystemSound`
