import '../../domain/entities/article.dart';

class ArticleModel extends Article {
  const ArticleModel({
    required String title,
    required String description,
    required String urlToImage,
    required DateTime publishedAt,
    required String content,
    String? author,
    String? url,
  }) : super(
    title: title,
    description: description,
    urlToImage: urlToImage,
    publishedAt: publishedAt,
    content: content,
    author: author,
    url: url,
  );

  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    String content = json['content'] ?? '';

    // Remove the "+XXX chars" from the content if present
    if (content.contains('+')) {
      content = content.substring(0, content.indexOf('+'));
    }

    return ArticleModel(
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      urlToImage: json['urlToImage'] ?? '',
      publishedAt: DateTime.tryParse(json['publishedAt'] ?? '') ?? DateTime.now(),
      content: content.trim(),  // Trim any whitespace
      author: json['author'],
      url: json['url'],
    );
  }


  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'description': description,
      'urlToImage': urlToImage,
      'publishedAt': publishedAt.toIso8601String(),
      'content': content,
      'author': author,
      'url': url,
    };
  }
}