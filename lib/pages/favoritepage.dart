import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';

class FavoritePage extends StatelessWidget {
  final fav = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Favorites")),
      body: Obx(() {
        if (fav.favorites.isEmpty) {
          return Center(child: Text("No favorites yet"));
        }

        return ListView.builder(
          itemCount: fav.favorites.length,
          itemBuilder: (_, i) {
            final item = fav.favorites[i];
            return ListTile(
              leading: item.image != null
                  ? Image.network(item.image!, width: 60)
                  : Icon(Icons.tv),
              title: Text(item.name),
              subtitle: Text(item.summary ?? ""),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () => fav.removeFavorite(item.id),
              ),
            );
          },
        );
      }),
    );
  }
}
