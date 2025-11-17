import 'package:flutter/material.dart';
import '../models/anime_model.dart';
import '../utils/favorite_manager.dart';

class DetailScreen extends StatefulWidget {
  final Anime anime;
  const DetailScreen({super.key, required this.anime});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  void _checkFavorite() async {
    final fav = await FavoriteManager.isFavorite(widget.anime);
    setState(() => isFavorite = fav);
  }

  void _toggleFavorite() async {
    await FavoriteManager.toggleFavorite(widget.anime);
    setState(() => isFavorite = !isFavorite);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.anime.title),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            icon: Icon(
              isFavorite ? Icons.favorite : Icons.favorite_border,
              color: isFavorite ? Colors.pink : Colors.white,
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(widget.anime.imageUrl, height: 300),
              ),
            ),
            const SizedBox(height: 16),
            Text(widget.anime.title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Row(
              children: [
                const Icon(Icons.star, color: Colors.orange),
                const SizedBox(width: 4),
                Text(widget.anime.score.toString()),
              ],
            ),
            const SizedBox(height: 16),
            Text(widget.anime.synopsis),
          ],
        ),
      ),
    );
  }
}
