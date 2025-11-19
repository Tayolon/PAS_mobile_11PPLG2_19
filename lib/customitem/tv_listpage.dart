import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';

class TvListpage extends StatelessWidget {
  TvListpage({super.key});

  final Tvcontroller tvcontroller = Get.put(
    Tvcontroller(),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Daftar Pemain")),
      body: Obx(() {
        return ListView.builder(
          itemCount: tvcontroller.tv.length,
          itemBuilder: (context, index) {
            final p = tvcontroller.tv[index];
            return ListTile(
              leading: Image.asset(p.imageAsset, width: 48, height: 48),
              title: Text(p.nama),
              subtitle: Text("${p.id} • ${p.url}"),
            );
          },
        );
      }),
    );
  }
}
