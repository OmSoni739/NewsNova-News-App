import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:NewsNova/models/slider_model.dart';

class Sliders {
  final List<sliderModel> sliders = [];

  // Public getter for private _news list
  List<sliderModel> get news => sliders;

  Future<void> getSlider() async {
    const String url =
        "https://newsapi.org/v2/top-headlines?country=us&category=business&apiKey=e683ec31a1d545c5ad30134f091c1c80";

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);

        if (jsonData["status"] == "ok") {
          sliders.clear();

          for (var element in jsonData["articles"]) {
            if (element["urlToImage"] != null && element["description"] != null) {
              sliders.add(sliderModel(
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
