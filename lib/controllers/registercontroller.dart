import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_19/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Registercontroller extends GetxController {
  final TextEditingController usernameControllerreg = TextEditingController();
  final TextEditingController passwordControllerreg = TextEditingController();
  final TextEditingController fullnameControllerreg = TextEditingController();
  final TextEditingController emailcontrollerreg = TextEditingController();

  final isLoading = false.obs;
  final AuthController authController = Get.put(AuthController());

  var statusLogin = 'Status Login'.obs;


  bool login() {
    if (usernameControllerreg.text == 'admin123' && passwordControllerreg.text == 'admin123') {
      statusLogin.value = 'Login Berhasil';
      return true;
    } else {
      statusLogin.value = 'Login Gagal';
      return false;
    }
  }
    Future<void> register() async {
    final usernamereg = usernameControllerreg.text.trim();
    final passwordreg = passwordControllerreg.text.trim();
    final fullnamereg = fullnameControllerreg.text.trim();
    final emailreg = emailcontrollerreg.text.trim();
    if (usernamereg.isEmpty || passwordreg.isEmpty) {
      Get.snackbar("Error", "Please fill all fields");
      return;
    }

    try {
      isLoading.value = true;
      var url = Uri.parse("https://mediadwi.com/api/latihan/register-user");
      var response = await http.post(
        url,
        body: {"username": usernamereg, "password": passwordreg},
        );

      print("Response body: ${response.body}");
      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data['token'] ?? '');

        Get.snackbar("Success", data['message'] ?? "Login successful!");
        
      } else {
        Get.snackbar(
          "Login Failed",
          data['message'] ?? "Invalid credentials",
        );Get.offAllNamed(AppRoutes.SplashscreenPage);
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to connect to server: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
//admin123