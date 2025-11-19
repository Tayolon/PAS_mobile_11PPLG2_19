import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';

class Tvbinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Tvcontroller>(() => Tvcontroller());
  }
}
