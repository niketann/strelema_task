import 'package:get/get.dart';

import 'secure_storage_service.dart';

class AuthService extends GetxService {
  final SecureStorageService secureStorage =
  Get.find();

  Future<bool> login({
    required String phone,
    required String password,
  }) async {
    await secureStorage.saveUser(phone);
    return true;
  }

  Future<void> logout() async {
    await secureStorage.clearUser();
  }

  Future<bool> isLoggedIn() async {
    return await secureStorage.getUser() != null;
  }

  Future<void> register({
    required String phone,
    required String password,
  }) async {
    await secureStorage.saveUser(phone);
  }

  Future<String?> getCurrentUser() async {
    return await secureStorage.getUser();
  }
}