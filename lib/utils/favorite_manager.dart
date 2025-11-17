import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/anime_model.dart';

class FavoriteManager {
  static const String key = 'favorites';

  static Future<List<Anime>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonList = prefs.getStringList(key) ?? [];
    return jsonList.map((json) => Anime.fromJson(jsonDecode(json))).toList();
  }

  static Future<void> toggleFavorite(Anime anime) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(key) ?? [];
    final animeJson = jsonEncode({
      'mal_id': anime.id,
      'title': anime.title,
      'images': {'jpg': {'image_url': anime.imageUrl}},
      'score': anime.score,
      'synopsis': anime.synopsis,
    });

    if (current.contains(animeJson)) {
      current.remove(animeJson);
    } else {
      current.add(animeJson);
    }

    await prefs.setStringList(key, current);
  }

  static Future<bool> isFavorite(Anime anime) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getStringList(key) ?? [];
    final animeJson = jsonEncode({
      'mal_id': anime.id,
      'title': anime.title,
      'images': {'jpg': {'image_url': anime.imageUrl}},
      'score': anime.score,
      'synopsis': anime.synopsis,
    });
    return current.contains(animeJson);
  }
}
