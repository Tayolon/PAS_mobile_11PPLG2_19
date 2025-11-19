import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class RegisterController extends GetxController {
  RxBool isLoading = false.obs;

  Future<bool> register({
    required String username,
    required String password,
    required String fullName,
    required String email,
  }) async {
    try {
      isLoading.value = true;

      var url = Uri.parse("https://mediadwi.com/api/latihan/register-user");

      var response = await http.post(
        url,
        body: {
          "username": username,
          "password": password,
          "full_name": fullName,
          "email": email,
        },
      );

      var data = jsonDecode(response.body);

      return data["status"] == true;
    } catch (e) {
      print("Register error: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
