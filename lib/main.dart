import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'dart:io' show Platform;
import 'core/repositories/service_locator.dart';
import 'core/models/user_adapter.dart';
import 'core/models/score_adapter.dart';
import 'constants/app_theme.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive for persistent local storage
  await Hive.initFlutter();

  // Register Hive adapters for custom types
  Hive.registerAdapter(AppUserAdapter());
  Hive.registerAdapter(QuizScoreAdapter());

  // Configure window for desktop
  if (Platform.isWindows || Platform.isMacOS || Platform.isLinux) {
    await _configureDesktopWindow();
  }

  print(
    '✓ Platform: ${Platform.operatingSystem} - Using Repository Pattern with Hive',
  );

  // Initialize dependency injection (service locator)
  // This will set up either Firebase or local repositories based on platform
  await initializeServiceLocator();

  // Set system UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const QuizApp());
}

/// Configure desktop window properties
/// Note: Windows sizing is handled in windows/runner/main.cpp (1400x900 default)
Future<void> _configureDesktopWindow() async {
  try {
    // Set preferred orientations for desktop
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    debugPrint('✓ Desktop window configured for orientation support');
  } catch (e) {
    debugPrint('✗ Desktop window configuration error: $e');
  }
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QuizMaster',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildTheme(),
      home: const SplashScreen(),
    );
  }
}
