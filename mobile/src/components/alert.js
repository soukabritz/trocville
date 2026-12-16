import { Alert, Platform } from 'react-native';

export default function alert(title, message, buttons) {
  if (Platform.OS !== 'web') {
    Alert.alert(title, message, buttons);
    return;
  }

  const text = [title, message].filter(Boolean).join('\n\n');
  if (!buttons || buttons.length === 0) {
    window.alert(text);
    return;
  }

  const confirmed = window.confirm(text);
  const choice = confirmed
    ? buttons.find((button) => button.style !== 'cancel')
    : buttons.find((button) => button.style === 'cancel');
  choice?.onPress?.();
}
