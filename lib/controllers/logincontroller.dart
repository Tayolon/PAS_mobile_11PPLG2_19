import 'dart:convert';

import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class LoginAPIController extends GetxController {
  RxBool isLoading = false.obs;

  Future<bool> login(String username, String password) async {
    try {
      isLoading.value = true;

      var url = Uri.parse("https://mediadwi.com/api/latihan/login");
      var response = await http.post(
        url,
        body: {"username": username, "password": password},
      );

      var data = jsonDecode(response.body);

      if (data["status"] == true) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", data["token"]);
        return true;
      }
      return false;
    } catch (e) {
      print("Login error: $e");
      return false;
    } finally {
      isLoading.value = false;
    }
  }
}
