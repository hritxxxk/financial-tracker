import 'dart:convert';
import 'dart:math';

class SecureDataManager {
  // Simple in-memory storage for testing
  static final Map<String, String> _storage = {};
  
  // Simple encryption simulation for testing
  static const String _mockKey = 'mock-encryption-key-32-characters';
  
  // Simple encryption method for testing
  String encryptData(String plainText) {
    // For testing purposes, we'll just base64 encode the data
    // In a real app, you would use proper encryption
    return base64Encode(utf8.encode(plainText));
  }
  
  // Simple decryption method for testing
  String decryptData(String encryptedData) {
    try {
      // For testing purposes, we'll just base64 decode the data
      // In a real app, you would use proper decryption
      return utf8.decode(base64Decode(encryptedData));
    } catch (e) {
      throw Exception('Failed to decrypt data: $e');
    }
  }
  
  // Store a value
  Future<void> writeSecure(String key, String value) async {
    _storage[key] = value;
  }
  
  // Read a value
  Future<String?> readSecure(String key) async {
    return _storage[key];
  }
  
  // Delete a value
  Future<void> deleteSecure(String key) async {
    _storage.remove(key);
  }
  
  // Clear all storage
  Future<void> clearAllSecure() async {
    _storage.clear();
  }
}