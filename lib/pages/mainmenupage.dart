import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/navcontroller.dart';

class Mainmenupage extends StatelessWidget {
  Mainmenupage({super.key});

  final NavController mainmenuController = Get.put(NavController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: const Text("Main Menu"),
          centerTitle: true,
          backgroundColor: Colors.green,
        ),
        body: mainmenuController.pages[mainmenuController.selectedIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: mainmenuController.selectedIndex.value,
          onTap: mainmenuController.changePage,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.green,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: "Tvshow",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: "Favorite",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.tv), label: "Favorite"),
            BottomNavigationBarItem(icon: Icon(Icons.phone), label: "Favorite"),
            // BottomNavigationBarItem(icon: Icon(Icons.fireplace), label: "API"),
            BottomNavigationBarItem(
              icon: Icon(Icons.monitor_heart_rounded),
              label: "Notif",
            ),
          ],
        ),
      ),
    );
  }
}
