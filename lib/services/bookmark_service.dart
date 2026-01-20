import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:NewsNova/models/article_model.dart';

class BookmarkService {
  static const String _key = 'bookmarked_articles';

  // Read bookmarks from SharedPreferences (stored as a JSON array string)
  static Future<List<ArticleModel>> getBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = prefs.getString(_key);
    if (jsonString == null || jsonString.isEmpty) return [];
    final List decoded = json.decode(jsonString);
    return decoded.map((item) => ArticleModel.fromJson(Map<String, dynamic>.from(item))).toList();
  }

  // Save a full list back to SharedPreferences
  static Future<void> _saveAll(List<ArticleModel> list) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = json.encode(list.map((a) => a.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

  // Add article to bookmarks if it doesn't exist
  static Future<void> addBookmark(ArticleModel article) async {
    final bookmarks = await getBookmarks();
    if (bookmarks.any((a) => a.url == article.url)) return; // avoid duplicates
    bookmarks.add(article);
    await _saveAll(bookmarks);
  }

  // Remove by url
  static Future<void> removeBookmark(String url) async {
    final bookmarks = await getBookmarks();
    bookmarks.removeWhere((a) => a.url == url);
    await _saveAll(bookmarks);
  }

  // Check if a url is bookmarked
  static Future<bool> isBookmarked(String? url) async {
    if (url == null) return false;
    final bookmarks = await getBookmarks();
    return bookmarks.any((a) => a.url == url);
  }

  // Toggle bookmark state and return new state (true = bookmarked)
  static Future<bool> toggleBookmark(ArticleModel article) async {
    final currently = await isBookmarked(article.url);
    if (currently) {
      await removeBookmark(article.url!);
      return false;
    } else {
      await addBookmark(article);
      return true;
    }
  }
}
