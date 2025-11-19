import 'package:flutter/material.dart';
import 'package:pas_mobile_11pplg2_19/customitem/model_tvshow.dart';
class TvShowCard extends StatelessWidget {
  final Tvshow show;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;
  final VoidCallback? onTap;

  const TvShowCard({
    super.key,
    required this.show,
    required this.isFavorite,
    required this.onFavoriteTap,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final imageUrl = show.image;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: imageUrl != null && imageUrl.isNotEmpty
            ? Image.network(
                imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 40),
              )
            : const Icon(Icons.image_not_supported, size: 40),
        title: Text(show.name),
        subtitle: Text(
          show.summary?.replaceAll(RegExp(r'<[^>]*>'), '') ?? '',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: IconButton(
          icon: Icon(
            isFavorite ? Icons.favorite : Icons.favorite_border,
            color: isFavorite ? Colors.red : null,
          ),
          onPressed: onFavoriteTap,
        ),
      ),
    );
  }
}
