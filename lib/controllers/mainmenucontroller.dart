import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tv_listpage.dart';
import 'package:pas_mobile_11pplg2_19/pages/favoritepage.dart';
import 'package:pas_mobile_11pplg2_19/pages/home_page.dart';

class MainmenuController extends GetxController {
  var selectedIndex = 0.obs;

  final List<Widget> pages = [
    Favoritepage(),
    TvListpage(),
    HomePage(),
  ];

  void changePage(int index) {
    selectedIndex.value = index;
  }
}
