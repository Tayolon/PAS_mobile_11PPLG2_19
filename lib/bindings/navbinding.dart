import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tv_listpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';
class Mainmenubinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TvListpage>(() => TvListpage());
    Get.lazyPut<Favoritepage>(() => Favoritepage());
    Get.lazyPut<HomePage>(() => HomePage());
  }
}
