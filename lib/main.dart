import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/bindings/splashbinding.dart';
import 'package:pas_mobile_11pplg2_19/routes/pages.dart';
void main() async {
WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'TV Shows GetX',
      debugShowCheckedModeBanner: false,
      initialBinding: SplashBinding(),
      initialRoute: '/splash',
      getPages: AppPages.Loginapipage ,
      theme: ThemeData(primarySwatch: Colors.green),
    );
  }
}
