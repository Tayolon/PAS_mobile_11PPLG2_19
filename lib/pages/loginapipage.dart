import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/loginapi_controller.dart';
import 'package:pas_mobile_11pplg2_19/customitem/custominput.dart';
import 'package:pas_mobile_11pplg2_19/customitem/customtext.dart';

class Loginapipage extends StatelessWidget {
  final controller = Get.put(LoginAPIController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Page"), centerTitle: true),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade400,
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Customtext(
                  label: "Username",
                  color: Colors.black,
                  pass: false,
                  controller: controller.usernameController,
                  isNumber: false,
                ),
                const SizedBox(height: 16),
                Customtext(
                  label: "Password",
                  color: Colors.black,
                  pass: true,
                  controller: controller.passwordController,
                  isNumber: false,
                ),
                const SizedBox(height: 24),

                Obx(() {
                  if (controller.isLoading.value) {
                    return const SizedBox(
                      height: 50,
                      width: 50,
                      child: CircularProgressIndicator(
                        color: Colors.green,
                        strokeWidth: 4,
                      ),
                    );
                  } else {
                    return CustomInput(
                      label: "Confirm",
                      color: Colors.green,
                      onPressed: controller.login,
                    );
                  }
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
