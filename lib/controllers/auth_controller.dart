import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:pas_mobile_11pplg2_19/routes/route.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final fullnameController = TextEditingController();
  final emailController = TextEditingController();

  Future<void> login() async {
    final username = usernameController.text.trim();
    final password = passwordController.text.trim();

if (username.isEmpty || password.isEmpty) {
Get.snackbar('Error', 'Isi username & password');
return;
}


try {
isLoading.value = true;
final url = Uri.parse('https://mediadwi.com/api/latihan/login');
final resp = await http.post(url, body: {
'username': username,
'password': password,
});


final data = jsonDecode(resp.body);
if (resp.statusCode == 200 && data['status'] == true) {
final prefs = await SharedPreferences.getInstance();
await prefs.setString('token', data['token'] ?? '');


// store user data if returned
if (data['data'] != null) {
final d = data['data'];
await prefs.setString('name', d['name'] ?? '');
await prefs.setString('email', d['email'] ?? '');
await prefs.setString('photo', d['photo'] ?? '');
}


Get.offAllNamed(AppRoutes.home);
} else {
Get.snackbar('Login failed', data['message'] ?? 'Cek kredensial');
}
} catch (e) {
Get.snackbar('Error', 'Gagal koneksi: $e');
} finally {
isLoading.value = false;
}
}


Future<void> register() async {
final username = usernameController.text.trim();
final password = passwordController.text.trim();
final fullname = fullnameController.text.trim();
final email = emailController.text.trim();


if (username.isEmpty || password.isEmpty || fullname.isEmpty || email.isEmpty) {
Get.snackbar('Error', 'Isi semua field');
return;
}


try {
isLoading.value = true;
final url = Uri.parse('https://mediadwi.com/api/latihan/register-user');
final resp = await http.post(url, body: {
'username': username,
'password': password,
'full_name': fullname,
'email': email,
});


final data = jsonDecode(resp.body);
if (resp.statusCode == 200 && data['status'] == true) {
Get.snackbar('Success', data['message'] ?? 'Register berhasil');
// optionally auto-login or redirect to login
Get.offAllNamed(AppRoutes.login);
} else {
Get.snackbar('Register failed', data['message'] ?? 'Cek input');
}
} catch (e) {
Get.snackbar('Error', 'Gagal koneksi: $e');
} finally {
isLoading.value = false;
}
}


Future<void> logout() async {
final prefs = await SharedPreferences.getInstance();
await prefs.remove('token');
Get.offAllNamed(AppRoutes.login);
}
}