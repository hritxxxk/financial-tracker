import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> saveUserData(Map<String, String> data) async {
    await _firestore.collection('users').doc('user_id').set(data);
  }
}