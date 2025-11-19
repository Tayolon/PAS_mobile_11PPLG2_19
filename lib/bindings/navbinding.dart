import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_19/pages/tvlist_page.dart';
class Mainmenubinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TvListpage>(() => TvListpage());
    Get.lazyPut<FavoritePage>(() => FavoritePage());
    Get.lazyPut<HomePage>(() => HomePage());
  }
}
