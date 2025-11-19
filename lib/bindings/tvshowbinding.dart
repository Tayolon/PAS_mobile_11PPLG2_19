import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';

class TvShowBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TvController>(() => TvController());
  }
}
