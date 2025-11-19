import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/auth_controller.dart';
import 'package:pas_mobile_11pplg2_19/database_helper.dart';
import 'package:pas_mobile_11pplg2_19/routes/pages.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Global AuthController
  Get.put(AuthController());


  final dbHelper = DatabaseHelper.instance;
  final user = await dbHelper.getUser();
  final isLoggedIn = user != null && user['isLoggedIn'] == 1;

  runApp(MyApp(isLoggedIn: isLoggedIn));
}

class MyApp extends StatelessWidget {
  final bool isLoggedIn;
  const MyApp({super.key, required this.isLoggedIn});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: AppRoutes.Loginapipage,
      getPages: AppPages.pages,
    );
  }
}