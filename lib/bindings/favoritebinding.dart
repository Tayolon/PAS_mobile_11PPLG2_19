import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';

class FavoriteBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<FavoriteController>(() => FavoriteController());
  }
}
