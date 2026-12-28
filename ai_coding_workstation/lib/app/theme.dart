import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Apple-inspired dark theme for the AI Coding Workstation
/// Optimized for iPhone with Dynamic Island and safe area awareness
ThemeData appleDarkTheme() {
  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF000000),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF000000),
      foregroundColor: Color(0xFFFFFFFF),
      elevation: 0,
      centerTitle: true,
      toolbarHeight: kToolbarHeight,
    ),
    indicatorColor: const Color(0xFF007AFF),
    tabBarTheme: const TabBarTheme(
      indicator: BoxDecoration(
        color: Color(0xFF007AFF),
      ),
    ),
    cardColor: const Color(0xFF1E1E1E),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF007AFF),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(double.infinity, 50),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Color(0xFFFFFFFF),
        side: const BorderSide(color: Color(0xFF8E8E8E)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: Color(0xFF8E8E8E)),
      filled: true,
      fillColor: const Color(0xFF2C2C2E),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFF8E8E8E), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF007AFF), width: 2),
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 32,
        fontWeight: FontWeight.w300,
        letterSpacing: -0.5,
      ),
      displayMedium: TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 28,
        fontWeight: FontWeight.w300,
        letterSpacing: -0.4,
      ),
      bodyLarge: TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 17,
        height: 1.2,
      ),
      bodyMedium: TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 15,
        height: 1.3,
      ),
      labelLarge: TextStyle(
        color: Color(0xFF000000),
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        color: Color(0xFF000000),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
    ),
    scaffoldBackgroundColor: const Color(0xFF000000),
    platform: TargetPlatform.iOS,
  );
}

/// Apple-inspired light theme for the AI Coding Workstation
ThemeData appleLightTheme() {
  return ThemeData(
    useMaterial3: false,
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFFFFFFF),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFFFFFF),
      foregroundColor: Color(0xFF000000),
      elevation: 0,
      centerTitle: true,
      toolbarHeight: kToolbarHeight,
    ),
    indicatorColor: const Color(0xFF007AFF),
    tabBarTheme: const TabBarTheme(
      indicator: BoxDecoration(
        color: Color(0xFF007AFF),
      ),
    ),
    cardColor: const Color(0xFFFFFFFF),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF007AFF),
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minimumSize: const Size(double.infinity, 50),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Color(0xFF000000),
        side: const BorderSide(color: Color(0xFF8E8E8E)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: Color(0xFF8E8E8E)),
      filled: true,
      fillColor: const Color(0xFFF2F2F7),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Color(0xFFCCCCCC), width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFF007AFF), width: 2),
      ),
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: Color(0xFF000000),
        fontSize: 32,
        fontWeight: FontWeight.w300,
        letterSpacing: -0.5,
      ),
      displayMedium: TextStyle(
        color: Color(0xFF000000),
        fontSize: 28,
        fontWeight: FontWeight.w300,
        letterSpacing: -0.4,
      ),
      bodyLarge: TextStyle(
        color: Color(0xFF000000),
        fontSize: 17,
        height: 1.2,
      ),
      bodyMedium: TextStyle(
        color: Color(0xFF000000),
        fontSize: 15,
        height: 1.3,
      ),
      labelLarge: TextStyle(
        color: Color(0xFF000000),
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        color: Color(0xFF000000),
        fontSize: 15,
        fontWeight: FontWeight.w500,
      ),
    ),
    scaffoldBackgroundColor: const Color(0xFFFFFFFF),
    platform: TargetPlatform.iOS,
  );
}

/// Platform service abstraction for iOS-specific functionality
abstract class PlatformService {
  /// Get system information (device model, OS version, etc.)
  Future<Map<String, String>> getSystemInfo();

  /// Secure storage access (Keychain on iOS)
  Future<String> readSecureString(String service, {required String key});

  /// Future-safe read
  Future<void> writeSecureString(String service, {required String key, required String value});

  /// Check if running on iOS
  bool get isIOS;

  /// Check if running on macOS
  bool get isMacOS;

  /// Check if running on Windows
  bool get isWindows;

  /// Exit app (platform-specific)
  Future<void> exitApp();

  /// Show rating prompt (platform-appropriate)
  Future<void> showRateAppPrompt();
}

/// iOS-specific platform service implementation
class IOSPlatformService implements PlatformService {
  @override
  bool get isIOS => Theme.of(NavigatorContext?)?.platform == TargetPlatform.iOS || true;

  @override
  bool get isMacOS => false;

  @override
  bool get isWindows => false;

  @override
  Future<Map<String, String>> getSystemInfo async {
    return {
      'platform': 'iOS',
      'model': 'iPhone', // Would use UIDevice in implementation
      'version': '17.0', // Would use UIDevice.current.systemVersion
    };
  }

  @override
  Future<String> readSecureString(String service, {required String key}) async {
    // In real implementation: use flutter_keychain
    // For now: return null
    return '';
  }

  @override
  Future<void> writeSecureString(String service, {required String key, required String value}) async {
    // In real implementation: use flutter_keychain + Keychain
    // For now: no-op
  }

  @override
  Future<void> exitApp() async {
    // iOS: pop until root and maybe use system channel
    rethrow UnsupportedError('exitApp not implemented in web/widget-only build');
  }

  @override
  Future<void> showRateAppPrompt() async {
    // iOS: use AppStore review dialog or defer
    // For now: no-op
  }
}