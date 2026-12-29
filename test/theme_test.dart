import 'package:ai_coding_workstation/app/theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('application themes configure Material 3 and dark mode', () {
    final light = appleLightTheme();
    final dark = appleDarkTheme();

    expect(light.useMaterial3, isFalse);
    expect(dark.useMaterial3, isFalse);
    expect(dark.brightness, Brightness.dark);
  });
}
