import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/anime_model.dart';

class ApiService {
  static const String baseUrl = 'https://api.jikan.moe/v4/top/anime';

  static Future<List<Anime>> fetchTopAnime() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> animeList = data['data'];
      return animeList.map((e) => Anime.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load anime');
    }
  }
}
