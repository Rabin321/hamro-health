import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorage {
  static const _storage = FlutterSecureStorage();

  static Future<void> clear() async {
    await _storage.deleteAll();
  }

  static Future<void> deleteToken() async {
    await _storage.delete(key: "access_token");
  }

  static Future<String?> getToken() async {
    return await _storage.read(key: "access_token");
  }
}
