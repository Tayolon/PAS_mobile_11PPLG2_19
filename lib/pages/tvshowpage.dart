import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';

class MobileFootballPlayer extends StatelessWidget {
  MobileFootballPlayer({super.key});

  final Tvcontroller tvcontroller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: tvcontroller.tv.length,
        itemBuilder: (context, index) {
          final tv = tvcontroller.tv[index];
          return ListTile(
            leading: Image.asset(tv.imageAsset, width: 48, height: 48),
            title: Text(tv.nama),
            subtitle: Text("${tv.id} • ${tv.url}"),
          );
        },
      ),
    );
  }
}
