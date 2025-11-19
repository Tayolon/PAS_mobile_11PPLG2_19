import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';
import 'package:pas_mobile_11pplg2_19/customitem/model_tvshow.dart';

class TvListpage extends StatelessWidget {
  final c = Get.put(TvController());
  final fav = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("TV Shows")),
      body: Obx(() {
        if (c.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: c.shows.length,
          itemBuilder: (context, index) { 
            final show = c.shows[index];
            return Card(
              child: ListTile(
                leading: Image.network(show.image.medium, width: 60),
                title: Text(show.name),
                trailing: IconButton(
                  icon: Icon(Icons.favorite),
                  onPressed: () => fav.addFavorite(show),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
