import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';
import 'package:pas_mobile_11pplg2_19/customitem/tvshow_model.dart';
class TvDetailPage extends StatelessWidget {
  const TvDetailPage({super.key});
  @override
  Widget build(BuildContext context) {
    final TvShow show = Get.arguments as TvShow;
    final fav = Get.find<FavoriteController>();

    return Scaffold(
      appBar: AppBar(
        title: Text(show.name),
        actions: [
          Obx(() => IconButton(
                icon: Icon(fav.isFavorite(show.id) ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () => fav.toggleFavorite(show),
              ))
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Center(
            child: show.image != null && show.image!.isNotEmpty
                ? Image.network(show.image!, width: 250, errorBuilder: (_, __, ___) => const Icon(Icons.broken_image))
                : const SizedBox.shrink(),
          ),
          const SizedBox(height: 12),
          Text(show.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text('Rating: ${show.rating ?? '-'}'),
          const SizedBox(height: 12),
          Text(show.summary?.replaceAll(RegExp(r'<[^>]*>'), '') ?? '', style: const TextStyle(fontSize: 16)),
        ]),
      ),
    );
  }
}