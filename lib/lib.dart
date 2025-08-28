import 'package:flutter/material.dart';
import 'package:wealthstats/screens/splash_screen.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:local_auth/local_auth.dart';
import 'firebase_options.dart'; // Generated after Firebase setup

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Hive.initFlutter();
  await Hive.openBox('fintrackBox');

  final LocalAuthentication auth = LocalAuthentication();
  bool isAuthenticated = false;
  try {
    isAuthenticated = await auth.authenticate(
      localizedReason: 'Authenticate to access FinTrack India',
      options: const AuthenticationOptions(biometricOnly: true),
    );
  } catch (e) {
    print('Biometric auth failed: $e');
  }

  runApp(MyApp(isAuthenticated));
}

class MyApp extends StatelessWidget {
  final bool isAuthenticated;

  const MyApp(this.isAuthenticated, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FinTrack India',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark),
      ),
      themeMode: ThemeMode.system,
      home: isAuthenticated ? const SplashScreen() : const AuthScreen(),
    );
  }
}

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            final LocalAuthentication auth = LocalAuthentication();
            bool authenticated = await auth.authenticate(
              localizedReason: 'Authenticate to access FinTrack India',
              options: const AuthenticationOptions(biometricOnly: true),
            );
            if (authenticated) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const SplashScreen()),
              );
            }
          },
          child: const Text('Unlock with Biometrics'),
        ),
      ),
    );
  }
}