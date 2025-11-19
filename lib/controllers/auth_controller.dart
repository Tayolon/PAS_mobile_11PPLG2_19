import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';


class AuthController extends GetxController {
  var userName = ''.obs;
  var userEmail = ''.obs;
  var userPhoto = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    userName.value = prefs.getString('name') ?? '';
    userEmail.value = prefs.getString('email') ?? '';
    userPhoto.value = prefs.getString('photo') ?? '';
  }
}
