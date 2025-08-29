import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: "x",
      authDomain: "x",
      projectId: "x",
      storageBucket: "x",
      messagingSenderId: "x",
      appId: "x",
      measurementId: "x",
    );
  }
}
