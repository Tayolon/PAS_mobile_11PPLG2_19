import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';
import 'package:pas_mobile_11pplg2_19/pages/tvlist_page.dart';

class MainmenuController extends GetxController {
  var selectedIndex = 0.obs;

  final List<Widget> pages = [
    FavoritePage(),
    TvListpage(),
    HomePage(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
  }
}
