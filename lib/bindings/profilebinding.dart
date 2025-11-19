import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/profilecontroller.dart';

class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
