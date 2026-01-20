import 'dart:convert';
import 'package:NewsNova/models/article_model.dart';
import 'package:http/http.dart' as http;

class News {
  final List<ArticleModel> _news = [];

  // Public getter for private _news list
  List<ArticleModel> get news => _news;

  Future<void> getNews() async {
    const String url =
        "https://newsapi.org/v2/everything?q=apple&from=2025-12-1&to=2025-12-31&sortBy=popularity&apiKey=e683ec31a1d545c5ad30134f091c1c80";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        if (jsonData["status"] == "ok") {
          _news.clear();

          for (var element in jsonData["articles"]) {
            if (element["urlToImage"] != null && element["description"] != null) {
              _news.add(ArticleModel(
                title: element["title"],
                description: element["description"],
                url: element["url"],
                urlToImage: element["urlToImage"],
                content: element["content"],
                author: element["author"],
              ));
            }
          }
        }
      } else {
        print("Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Failed to fetch news: $e");
    }
  }
}
