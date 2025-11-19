import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';
import 'package:pas_mobile_11pplg2_19/customitem/model_tvshow.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tvshow_card.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';

class TvListPage extends StatelessWidget {
  TvListPage({super.key});
  final TvController tvController = Get.find<TvController>();
  final FavoriteController favController = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TV Shows')),
      body: Obx(() {
        if (tvController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (tvController.shows.isEmpty) {
          return const Center(child: Text('No shows found'));
        }

        return ListView.builder(
          itemCount: tvController.shows.length,
          itemBuilder: (context, index) {
            final Tvshow show = tvController.shows[index];
            final bool isFav = favController.isFavorite(show.id);

            return TvShowCard(
              show: show,
              isFavorite: isFav,
              onFavoriteTap: () => favController.toggleFavorite(show),
              onTap: () => Get.toNamed(AppRoutes.tvshowdetail, arguments: show),
            );
          },
        );
      }),
    );
  }
}
