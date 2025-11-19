import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/customitem/model_tvshow.dart';

class Tvcontroller extends GetxController {
  var isMobile = true.obs;
  var tv = <Tvshow>[
    Tvshow(
      nama: 'Lionel Messi',
      id: 'Forward',
      url: 10,
      imageAsset: 'image/Messi.jpg',
    ),
    Tvshow(
      nama: 'Cristiano Ronaldo',
      id: 'Forward',
      url: 7,
      imageAsset: 'image/Ronaldo.jpg',
    ),
    // Tvshow(
    //   nama: 'Neymar Jr',
    //   posisi: 'Forward',
    //   nomorPunggung: 11,
    //   imageAsset: 'image/Neymar.jpg',
    // ),
  ].obs;

  void updatePlayer(int index, String nama, String posisi, int nomorPunggung) {
    tv[index].nama = nama;
    tv[index].id = posisi;
    tv[index].url = nomorPunggung;
    tv.refresh();
  }

  void updateLayout(BoxConstraints constraints) {
    isMobile.value = constraints.maxWidth < 600;
  }
}
