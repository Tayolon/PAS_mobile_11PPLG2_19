import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';

class Favoritebinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Favoritecontroller>(() => Favoritecontroller());
  }
}
