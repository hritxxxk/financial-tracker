// lib/screens/auth_wrapper.dart

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:wealthstats/services/auth_service.dart'; // Make sure this path is correct
import 'package:wealthstats/screens/home_screen.dart';   // Replace with your actual home screen
import 'package:wealthstats/screens/login_screen.dart'; // Replace with your actual login screen

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the AuthService from Provider
    final authService = Provider.of<AuthService>(context, listen: false);

    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        // User is logged in
        if (snapshot.connectionState == ConnectionState.active) {
          final User? user = snapshot.data;
          if (user == null) {
            // User is not logged in, show login screen
            return LoginScreen();
          }
          // User is logged in, show home screen
          return HomeScreen();
        }
        
        // Waiting for connection, show a loading indicator
        return Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        );
      },
    );
  }
}