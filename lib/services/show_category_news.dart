import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:NewsNova/models/slider_model.dart';
import 'package:NewsNova/models/show_category.dart';

class ShowCategoryNews {
  final List<ShowCategoryModel> categories = [];

  // Public getter for private _news list
  List<ShowCategoryModel> get news => categories;

  Future<void> getCategoryNews(String category) async {
     final url =
        "https://newsapi.org/v2/top-headlines?country=us&category=$category&apiKey=e683ec31a1d545c5ad30134f091c1c80";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        if (jsonData["status"] == "ok") {
          categories.clear();

          for (var element in jsonData["articles"]) {
            if (element["urlToImage"] != null &&
                element["description"] != null) {
              categories.add(
                ShowCategoryModel(
                  title: element["title"],
                  description: element["description"],
                  url: element["url"],
                  urlToImage: element["urlToImage"],
                  content: element["content"],
                  author: element["author"],
                ),
              );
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
