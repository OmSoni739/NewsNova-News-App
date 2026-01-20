class ArticleModel {
  String? author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  String? content;
  bool isBookmarked; // <-- Added this flag

  ArticleModel({
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.content,
    this.isBookmarked = false, // Default: not bookmarked
  });

  // ✅ Convert an ArticleModel object to a Map (for saving)
  Map<String, dynamic> toJson() {
    return {
      'author': author,
      'title': title,
      'description': description,
      'url': url,
      'urlToImage': urlToImage,
      'content': content,
      'isBookmarked': isBookmarked,
    };
  }

  // ✅ Create an ArticleModel object from a Map (for reading)
  factory ArticleModel.fromJson(Map<String, dynamic> json) {
    return ArticleModel(
      author: json['author'],
      title: json['title'],
      description: json['description'],
      url: json['url'],
      urlToImage: json['urlToImage'],
      content: json['content'],
      isBookmarked: json['isBookmarked'] ?? false,
    );
  }
}
