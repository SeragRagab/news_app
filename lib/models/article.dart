class Article {
  final String sourceName, title, description, content, url, image, author;
  final DateTime? publishedAt;

  Article.fromJson(Map<String, dynamic> json)
      : sourceName = json['source']?['name'] ?? '',
        title = json['title'] ?? '',
        description = json['description'] ?? '',
        content = json['content'] ?? '',
        url = json['url'] ?? '',
        image = json['urlToImage'] ?? '',
        author = json['author'] ?? '',
        publishedAt = DateTime.tryParse(json['publishedAt'] ?? '');
}