import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tv_listpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_19/pages/tvlist_page.dart';

void main() {
  runApp(GetMaterialApp(home: MainPage()));
}

class NavController extends GetxController {
  var selectedIndex = 0.obs;

  get pages => null;

  ValueChanged<int>? get changePage => null;

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }
}

class MainPage extends StatelessWidget {
  final NavController navController = Get.put(NavController());

  final List<Widget> pages = [
    FavoritePage(),
    TvListpage(),
    HomePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[navController.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.selectedIndex.value,
          onTap: navController.changeTabIndex,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.monitor_heart_rounded),
              label: "Calculator",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.add_shopping_cart),
              label: "Player",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_off_rounded),
              label: "Profile",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.phone), label: "Contact"),
          ],
        ),
      ),
    );
  }
}

class Calculator_page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text("Calculator Page", style: TextStyle(fontSize: 24)),
    );
  }
}
