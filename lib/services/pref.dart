import 'package:shared_preferences/shared_preferences.dart';

class Prefs {
  static const String favoritesKey = 'favorites_key';

  static Future<String?> getFavoritesJson() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(favoritesKey);
  }

  static Future<void> saveFavoritesJson(String jsonStr) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(favoritesKey, jsonStr);
  }
}
