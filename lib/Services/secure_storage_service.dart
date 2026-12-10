import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  final FlutterSecureStorage _storage =
      const FlutterSecureStorage();

  static const _tokenKey = "auth_token";
  static const _userKey = "user_data";
  static const _refreshKey = "auth_refreshtoken";

  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  Future<void> saveRefreshToken(String refreshtoken) async {
    await _storage.write(key: _refreshKey, value: refreshtoken);
  }

  Future<String?> getRefreshToken() async {
    return await _storage.read(key: _refreshKey);
  }



  Future<void> saveUserData(String data) async {
    await _storage.write(key: _userKey, value: data);
  }

  Future<String?> getUserData() async {
    return await _storage.read(key: _userKey);
  }

  Future<void> clearAll() async {
    await _storage.deleteAll();
  }
}