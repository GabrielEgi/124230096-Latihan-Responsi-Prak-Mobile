class Anime {
  final int id;
  final String title;
  final String imageUrl;
  final double score;
  final String synopsis;

  Anime({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.score,
    required this.synopsis,
  });

  factory Anime.fromJson(Map<String, dynamic> json) {
    return Anime(
      id: json['mal_id'],
      title: json['title'] ?? 'No Title',
      imageUrl: json['images']['jpg']['image_url'] ?? '',
      score: (json['score'] ?? 0).toDouble(),
      synopsis: json['synopsis'] ?? 'No synopsis available.',
    );
  }
}
