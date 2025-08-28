// lib/app_new.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/theme_provider.dart';
import 'package:wealthstats/routes/app_router.dart';
import 'package:wealthstats/theme/app_theme.dart';
import 'package:wealthstats/screens/home_screen.dart'; // Import home screen directly

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'WealthStats',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          debugShowCheckedModeBanner: false,
          onGenerateRoute: AppRouter.generateRoute,
          // Go directly to home screen instead of AuthWrapper
          home: const HomeScreen(),
        );
      },
    );
  }
}