import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'theme.dart';

import 'features/workspace/workspace_page.dart';
import 'features/terminal/terminal_page.dart';
import 'features/agents/agents_page.dart';
import 'features/models/models_page.dart';
import 'features/tools/tools_page.dart';
import 'features/settings/settings_page.dart';

/// Main application entry point for the AI Coding Workstation
void main() async {
  // Ensure thread-safe initialization
  WidgetsFlutterBinding.ensureInitialized();

  // Set system UI for iPhone - full edge-to-edge, safe area aware
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    systemNavigationBarColor: Color(0xFF000000), // Dark mode nav bar
    systemNavigationBarIconBrightness: Brightness.light,
    statusBarColor: Color(0xFF000000),
    statusBarBrightness: Brightness.dark,
    systemStatusBarColor: Color(0xFF000000),
    systemStatusBarIconBrightness: Brightness.dark,
  ));

  // Enable preferred orientations for iPhone
  System.setPreferredOrientations([DeviceOrientation.portraitUp])
      .catchError((_) => null); // Ignore if not supported

  runApp(const AIWorkstationApp());
}

/// Themed application wrapper
class AIWorkstationApp extends StatelessWidget {
  const AIWorkstationApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Use provider for theme switching
    return Provider<ThemeMode>(
      create: (_) => ThemeMode.dark,
      child: MaterialApp.router(
        title: 'AI Coding Workstation',
        debugShowCheckedModeBanner: false,
        theme: appleLightTheme(),
        darkTheme: appleDarkTheme(),
        themeMode: ThemeMode.dark, // Default to dark mode
        routerDelegate: _routerDelegate(),
        routeInformationParser: _routeParser(),
        routeInformationProvider: _routeProvider(),
        // iOS-specific settings
        navigatorKey: null, // Use default
        // Remove default shrink-wrap for performance
        scrollBehavior: const MaterialScrollBehavior().copy(
          dragDevices: {
            PointerDeviceKind.touch: true,
            PointerDeviceKind.mouse: true,
          },
        ),
      ),
    );
  }

  RouterDelegate _routerDelegate() {
    return RouterDelegate(
      initialRoute: '/workspace',
      currentConfiguration: _currentConfig(),
      onConfigurationChanged: (_) {},
      onRouteChanged: (_) {},
    );
  }

  RouteInformationParser<RouteInformation> _routeParser() {
    return RouteInformationParser<RouteInformation>(
      routeInformation: (_) => RouteInformation(
        location: _.location,
        state: _.state,
      ),
      onParsed: (_) {},
      onUnknownRoute: (_) => const RouteInformation(location: '/workspace'),
    );
  }

  RouteInformationProvider _routeProvider() {
    return RouteInformationProvider(initialLocation: '/workspace');
  }

  RouteConfiguration _currentConfig() => RouteConfiguration(location: '/workspace');
}

/// Bottom navigation bar for iPhone navigation
class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onDestinationSelected;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final List<BottomNavigationBarItem> _items = const <BottomNavigationBarItem>[
    BottomNavigationBarItem(
      icon: Icon(Icons.grid_3x3),
      label: 'Workspace',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.terminal),
      label: 'Terminal',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.people),
      label: 'Agents',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.model_training),
      label: 'Models',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.tools),
      label: 'Tools',
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.settings),
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onDestinationSelected,
      type: BottomNavigationBarType.fixed,
      backgroundColor: Color(0xFF000000),
      selectedItemColor: Color(0xFF007AFF),
      unselectedItemColor: Color(0xFF8E8E8E),
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: _items,
      elevation: 0,
    );
  }
}

/// Scaffold with iPhone-appropriate app bar and bottom nav
class AIWorkstationScaffold extends StatelessWidget {
  final Widget body;
  final String? appBarTitle;
  final int bottomNavIndex;
  final Function(int) onBottomNavSelected;
  final Widget? bottomNavBar;

  const AIWorkstationScaffold({
    super.key,
    required this.body,
    this.appBarTitle,
    required this.bottomNavIndex,
    required this.onBottomNavSelected,
    this.bottomNavBar,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // iPhone-safe area handling
      body: SafeArea(
        minimum: const EdgeInsets.only(bottom: kBottomNavigationBarHeight),
        child: body,
      ),
      // iPhone-style app bar
      appBar: AppBar(
        title: appBarTitle != null
            ? Text(
                appBarTitle!,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              )
            : null,
        backgroundColor: const Color(0xFF000000),
        foregroundColor: Color(0xFFFFFFFF),
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      // Bottom navigation for iPhone
      bottomNavigationBar: bottomNavBar ??
          AppBottomNavBar(
            currentIndex: bottomNavIndex,
            onDestinationSelected: onBottomNavSelected,
          ),
    );
  }
}