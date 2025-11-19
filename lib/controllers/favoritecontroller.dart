import 'dart:convert';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_19/customitem/model_tvshow.dart';
import 'package:pas_mobile_11pplg2_19/services/pref.dart';

class FavoriteController extends GetxController {
  final RxList<Tvshow> favorites = <Tvshow>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    final jsonStr = await Prefs.getFavoritesJson();
    if (jsonStr != null) {
      final List list = json.decode(jsonStr);
      favorites.assignAll(list.map((e) => Tvshow.fromJson(e)).toList());
    }
  }

  Future<void> _save() async {
    final jsonStr = json.encode(favorites.map((e) => e.toJson()).toList());
    await Prefs.saveFavoritesJson(jsonStr);
  }

  bool isFavorite(int id) => favorites.any((e) => e.id == id);

  void toggleFavorite(Tvshow show) {
    if (isFavorite(show.id)) {
      favorites.removeWhere((e) => e.id == show.id);
    } else {
      favorites.add(show);
    }
    _save();
  }

  void removeFavoriteById(int id) {
    favorites.removeWhere((e) => e.id == id);
    _save();
  }
}
