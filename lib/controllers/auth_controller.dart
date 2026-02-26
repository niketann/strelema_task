import 'package:get/get.dart';
import '../services/auth_service.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find<AuthService>();

  var isLoading = false.obs;
  Future<void> register({
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    if (phone.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    if (password != confirmPassword) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    isLoading.value = true;

    await _authService.register(
      phone: phone,
      password: password,
    );

    isLoading.value = false;

    Get.snackbar("Success", "Account created successfully");
    Get.offNamed('/login');
  }

  Future<void> login({
    required String phone,
    required String password,
  }) async {
    if (phone.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Phone & Password required");
      return;
    }

    isLoading.value = true;

    final success = await _authService.login(
      phone: phone,
      password: password,
    );

    isLoading.value = false;

    if (success) {
      Get.offAllNamed('/home');
    } else {
      Get.snackbar("Error", "Invalid credentials");
    }
  }


  void logout() {
    _authService.logout();
    Get.offAllNamed('/login');
  }

  Future<bool> isLoggedIn() {
    return _authService.isLoggedIn();
  }

  Future<String?> currentUser() {
    return _authService.getCurrentUser();
  }
}