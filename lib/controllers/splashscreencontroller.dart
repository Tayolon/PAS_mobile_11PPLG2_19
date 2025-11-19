import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashscreenController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    checklogin();
  }

  checklogin() async {
    await Future.delayed(Duration(seconds: 1));
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getString("Username") != null) {
      Get.offAllNamed(AppRoutes.Loginapipage);
    } else {
      Get.offAllNamed(AppRoutes.HomePage);
    }
  }
}
