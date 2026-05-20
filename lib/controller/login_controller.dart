import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latres/service/storage_service.dart';
import 'package:latres/routes/app_routes.dart';

class LoginController extends GetxController {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final StorageService _storage = Get.find<StorageService>();

  void login() async {
    String username = usernameController.text.trim();
    String password = passwordController.text.trim();

    const String testUsername = "Rama";
    const String testPassword = "123";

    if (username == testUsername && password == testPassword) {
      await _storage.saveLoginInfo(username);
      Get.offAllNamed(Routes.MAIN);
    } else {
      Get.snackbar('Error', 'Username atau Password Salah',
          snackPosition: SnackPosition.BOTTOM);
    }
  }

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
