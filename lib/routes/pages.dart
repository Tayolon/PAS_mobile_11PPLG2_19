import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:pas_mobile_11pplg2_19/bindings/homebinding.dart';
import 'package:pas_mobile_11pplg2_19/bindings/splashbinding.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tv_listpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_19/pages/loginapipage.dart';
import 'package:pas_mobile_11pplg2_19/registerpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/splashscreenpage.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';


class AppPages {
  static final  pages = [
    GetPage(name: AppRoutes.HomePage,page: () => HomePage(),binding: Homebinding(),),
    GetPage(name: AppRoutes.SplashscreenPage,page: () => SplashscreenPage(),binding: SplashBinding(),),
    GetPage(name: AppRoutes.Loginapipage,page: () => Loginapipage(),binding: SplashBinding(),),
    GetPage(name: AppRoutes.Registerpage,page: () => RegisterPage(),binding: SplashBinding(),),
    GetPage(name: AppRoutes.Tvshowpage,page: () => TvListpage(),binding: SplashBinding(),),
    GetPage(name: AppRoutes.Favoritepage,page: () => Favoritepage(),binding: SplashBinding(),),
  ];
}