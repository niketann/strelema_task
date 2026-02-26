import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

class SecureStorageService extends GetxService {
  final FlutterSecureStorage _storage =
  const FlutterSecureStorage();

  static const _userKey = "current_user";

  Future<void> saveUser(String phone) async {
    await _storage.write(key: _userKey, value: phone);
  }

  Future<String?> getUser() async {
    return await _storage.read(key: _userKey);
  }

  Future<void> clearUser() async {
    await _storage.delete(key: _userKey);
  }
}