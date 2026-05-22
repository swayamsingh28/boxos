import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/navigation/navigation_screen.dart';

void main() {
  runApp(const BoxOSApp());
}

class BoxOSApp extends StatelessWidget {
  const BoxOSApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: AppTheme.lightTheme,

      darkTheme: AppTheme.darkTheme,

      themeMode: ThemeMode.system,

      home: const NavigationScreen(),
    );
  }
}