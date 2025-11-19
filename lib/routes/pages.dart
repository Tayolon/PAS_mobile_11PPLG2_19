import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/bindings/authbinding.dart';
import 'package:pas_mobile_11pplg2_19/bindings/favoritebinding.dart';
import 'package:pas_mobile_11pplg2_19/bindings/loginapibinding.dart';
import 'package:pas_mobile_11pplg2_19/bindings/profilebinding.dart';
import 'package:pas_mobile_11pplg2_19/bindings/splashbinding.dart';
import 'package:pas_mobile_11pplg2_19/bindings/tvbinding.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tv_listpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_19/pages/loginapipage.dart';
import 'package:pas_mobile_11pplg2_19/pages/profilepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/splashscreenpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/tvshowdetailpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/tvshowpage.dart';
import 'package:pas_mobile_11pplg2_19/registerpage.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.splash,page: () => SplashscreenPage(),binding: SplashBinding(),),
    GetPage(name: AppRoutes.login,page: () => Loginapipage(),binding: LoginAPIBinding(),),
    GetPage(name: AppRoutes.register,page: () => RegisterPage(),binding: AuthBinding(),),
    GetPage(name: AppRoutes.home,page: () => HomePage(),bindings: [FavoriteBinding(),ProfileBinding(),AuthBinding(),],),
    GetPage(name: AppRoutes.tvList,page: () => TvListPage(),binding: TvBinding(),),
    GetPage(name: AppRoutes.favorite,page: () => FavoritePage(),binding: FavoriteBinding(),),
    GetPage(name: AppRoutes.profile,page: () => ProfilePage(),binding: ProfileBinding(),),
    GetPage(name: AppRoutes.tvshow,page: () => Tvshowpage(),binding: TvBinding(),),
    GetPage(name: AppRoutes.tvlist,page: () => TvListPage(),binding: TvBinding(),),
    GetPage(name: AppRoutes.tvshowdetail,page: () => TvDetailPage(),binding: TvBinding(),),
    GetPage(name: AppRoutes.loginapi,page: () => Loginapipage(),binding: LoginAPIBinding(),),
  ];
}
