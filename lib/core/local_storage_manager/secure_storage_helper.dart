import 'package:fixon/core/constants/keys.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageHelper {
  final FlutterSecureStorage secureStorage;
  SecureStorageHelper({required this.secureStorage});

  // =================== Getters =================
  Future<String?> getToken() async {
    return await secureStorage.read(key: Keys.token);
  }

  Future<String?> getuserId() async {
    return await secureStorage.read(key: Keys.userId);
  }

  Future<String?> getString(String key) async {
    return await secureStorage.read(key: key);
  }

  // =================== Setters =================
  Future<void> setString(String key, String value) async {
    await secureStorage.write(key: key, value: value);
  }

}
