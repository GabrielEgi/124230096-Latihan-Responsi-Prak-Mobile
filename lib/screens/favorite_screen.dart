import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import '../utils/favorite_manager.dart';
import 'detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<Anime>> favorites;

  @override
  void initState() {
    super.initState();
    favorites = FavoriteManager.getFavorites();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Anime Favorit'),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<Anime>>(
        future: favorites,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('Belum ada anime favorit.'));
          } else {
            final data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                final anime = data[index];
                return ListTile(
                  leading: Image.network(anime.imageUrl, width: 50),
                  title: Text(anime.title),
                  subtitle: Row(
                    children: [
                      const Icon(Icons.star, color: Colors.orange, size: 16),
                      const SizedBox(width: 4),
                      Text(anime.score.toString()),
                    ],
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(anime: anime),
                      ),
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
