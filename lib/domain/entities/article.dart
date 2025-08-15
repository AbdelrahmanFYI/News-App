class Article {
  final String title;
  final String description;
  final String urlToImage;
  final DateTime publishedAt;
  final String content;
  final String? author;
  final String? url;

  const Article({
    required this.title,
    required this.description,
    required this.urlToImage,
    required this.publishedAt,
    required this.content,
    this.author,
    this.url,
  });
}