import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg2_19/controllers/loginapi_controller.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';

class Loginapipage extends StatelessWidget {
  final controller = Get.put(LoginAPIController());

  @override
  Widget build(BuildContext context) {
    final c = Get.find<AuthController>();
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: c.usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: c.passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 16),
            Obx(
              () => c.isLoading.value
                  ? const CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: c.login,
                      child: const Text('Login'),
                    ),
            ),
            TextButton(
              onPressed: () => Get.toNamed(AppRoutes.register),
              child: const Text('Register'),
            ),
          ],
        ),
      ),
    );
  }
}
