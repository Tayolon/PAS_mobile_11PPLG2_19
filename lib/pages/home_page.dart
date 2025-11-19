import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/controllers/favoritecontroller.dart';
import 'package:pas_mobile_11pplg2_19/controllers/tvcontroller.dart';
import 'package:pas_mobile_11pplg2_19/routes/route.dart';
import '../controllers/auth_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final TvController tv = Get.find<TvController>();
    final FavoriteController fav = Get.find<FavoriteController>();
    final AuthController auth = Get.find<AuthController>();
    final navIndex = 0.obs;

    Widget tvList() {
      return Obx(() {
        if (tv.isLoading.value)
          return const Center(child: CircularProgressIndicator());
        return ListView.builder(
          itemCount: tv.shows.length,
          itemBuilder: (ctx, i) {
            final s = tv.shows[i];
            final isFav = fav.isFavorite(s.id);
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: s.image != null && s.image!.isNotEmpty
                    ? Image.network(
                        s.image!,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.broken_image),
                      )
                    : const Icon(Icons.tv),
                title: Text(s.name),
                subtitle: Text('Rating: ${s.rating ?? '-'}'),
                trailing: IconButton(
                  icon: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    color: isFav ? Colors.red : null,
                  ),
                  onPressed: () => fav.toggleFavorite(s),
                ),
                onTap: () => Get.toNamed(AppRoutes.tvshowdetail, arguments: s),
              ),
            );
          },
        );
      });
    }

    Widget favPage() {
      return Obx(() {
        if (fav.favorites.isEmpty)
          return const Center(child: Text('No favorites yet'));
        return ListView.builder(
          itemCount: fav.favorites.length,
          itemBuilder: (ctx, i) {
            final s = fav.favorites[i];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: s.image != null && s.image!.isNotEmpty
                    ? Image.network(
                        s.image!,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) =>
                            const Icon(Icons.broken_image),
                      )
                    : const Icon(Icons.tv),
                title: Text(s.name),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => fav.removeFavoriteById(s.id),
                ),
                onTap: () => Get.toNamed(AppRoutes.tvshowdetail, arguments: s),
              ),
            );
          },
        );
      });
    }

    Widget profilePage() {
      return Obx(() {
        final user = auth.user;
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              user['photo'] != null && (user['photo'] as String).isNotEmpty
                  ? CircleAvatar(
                      radius: 48,
                      backgroundImage: NetworkImage(user['photo']),
                    )
                  : const CircleAvatar(radius: 48, child: Icon(Icons.person)),
              const SizedBox(height: 12),
              Text(
                user['full_name'] ?? '-',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 6),
              Text(user['email'] ?? '-', style: const TextStyle(fontSize: 14)),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => auth.logout(),
                child: const Text('Logout'),
              ),
            ],
          ),
        );
      });
    }

    return Obx(
      () => Scaffold(
        appBar: AppBar(
          title: Text(['TV Shows', 'Favorites', 'Profile'][navIndex.value]),
        ),
        body: [tvList(), favPage(), profilePage()][navIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navIndex.value,
          onTap: (i) => navIndex.value = i,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.tv), label: 'Shows'),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
