// lib/screens/splash_screen.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/providers/auth_provider.dart' as auth;
import 'package:wealthstats/screens/home_screen.dart';
import 'package:wealthstats/screens/onboarding_screen.dart';

// --- THIS IS THE CORRECT SPLASH SCREEN ---
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToNextScreen();
  }

  Future<void> _navigateToNextScreen() async {
    // Wait for branding
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      // Navigate and replace the splash screen with the AuthWrapper
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const AuthWrapper(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Your beautiful splash screen UI is perfect, no changes needed here.
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2196F3), Color(0xFF21CBF3)],
          ),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.analytics, size: 80, color: Colors.white),
            SizedBox(height: 20),
            Text('WealthStats', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
            SizedBox(height: 10),
            Text('Advanced Financial Analytics', style: TextStyle(fontSize: 16, color: Colors.white70)),
            SizedBox(height: 40),
            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.white)),
          ],
        ),
      ),
    );
  }
}


// --- THIS IS THE CORRECT AUTH WRAPPER ---
// It should live here or in its own file, but let's keep it simple for now.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<auth.AuthProvider>(context, listen: false);

    return StreamBuilder<User?>(
      stream: authProvider.authStateChanges,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          // Show a loading indicator while checking for a user
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (snapshot.hasData) {
          // If there is a user, show the HomeScreen
          return const HomeScreen();
        } else {
          // If there is no user, show the OnboardingScreen
          return const OnboardingScreen();
        }
      },
    );
  }
}