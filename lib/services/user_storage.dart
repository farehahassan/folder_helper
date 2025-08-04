import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hip_physio/features/auth/model/user_model.dart';

class UserStorage {
  static const _storage = FlutterSecureStorage();
  static const _userKey = 'user_details';

  /// Saves the user model to secure storage
  Future<void> saveUser(UserModel user) async {
    try {
      final userJson = jsonEncode(user.toJson());
      await _storage.write(
        key: _userKey,
        value: userJson,
        // aOptions: _getAndroidOptions(),
      );
    } catch (e) {
      throw Exception('Failed to save user: $e');
    }
  }

  /// Retrieves the user model from secure storage
  Future<UserModel?> getUser() async {
    try {
      final userJson = await _storage.read(
        key: _userKey,
        // aOptions: _getAndroidOptions(),
      );
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        return UserModel.fromJson(userMap);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to retrieve user: $e');
    }
  }

  /// Deletes the user model from secure storage
  Future<void> deleteUser() async {
    try {
      await _storage.delete(
        key: _userKey,
        // aOptions: _getAndroidOptions(),
      );
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  /// Clears all data from secure storage
  Future<void> clearStorage() async {
    try {
      await _storage.deleteAll(
        // aOptions: _getAndroidOptions(),
      );
    } catch (e) {
      throw Exception('Failed to clear storage: $e');
    }
  }
}
