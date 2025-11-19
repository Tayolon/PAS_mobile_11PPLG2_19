import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_19/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginAPIController extends GetxController {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final isLoading = false.obs;
  final AuthController authController = Get.put(AuthController());

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

    if (username.isEmpty || password.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    try {
      isLoading.value = true;

      var url = Uri.parse("https://mediadwi.com/api/latihan/login");
      var response = await http.post(
        url,
        body: {"username": username, "password": password},
      );

      print("Response body: ${response.body}");
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data['token'] ?? '');

        Get.snackbar("Success", data['message'] ?? "Login successful!");
        Get.offAllNamed(AppRoutes.SplashscreenPage);
      } else {
        Get.snackbar("Login Failed", data['message'] ?? "Invalid credentials");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to connect to server: $e");
    } finally {
      isLoading.value = false;
    }
  } 

  @override
  void onClose() {
    usernameController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
