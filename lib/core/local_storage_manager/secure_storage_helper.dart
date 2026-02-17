import 'package:fixon/core/utiles/app_logger.dart';
import 'package:fixon/core/constants/keys.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageHelper {
  final FlutterSecureStorage secureStorage;
  SecureStorageHelper({required this.secureStorage});

  // =================== Getters =================
  Future<String?> getToken() async {
    try {
      return await secureStorage.read(key: Keys.token);
    } on Exception catch (e) {
      AppLogger.logError('Error getting token in secure storage', e);
      return null;
    }
  }

  Future<String?> getuserId() async {
    try {
      return await secureStorage.read(key: Keys.userId);
    } on Exception catch (e) {
      AppLogger.logError('Error getting user id in secure storage', e);
      return null;
    }
  }

  Future<String?> getString(String key) async {
    try {
      return await secureStorage.read(key: key);
    } on Exception catch (e) {
      AppLogger.logError('Error getting string in secure storage', e);
      return null;
    }
  }

  // =================== Setters =================
  Future<void> setString(String key, String value) async {
    try {
      await secureStorage.write(key: key, value: value);
    } on Exception catch (e) {
      AppLogger.logError('Error setting string in secure storage', e);
    }
  }

  Future<void> remove(String key) async {
    try {
      await secureStorage.delete(key: key);
    } on Exception catch (e) {
      AppLogger.logError('Error removing string in secure storage', e);
    }
  }
}
