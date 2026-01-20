import 'package:flutter/material.dart';
import 'package:NewsNova/services/bookmark_service.dart';
import 'package:NewsNova/models/article_model.dart';
import 'package:NewsNova/pages/news_detail.dart';

class BookmarksPage extends StatefulWidget {
  const BookmarksPage({Key? key}) : super(key: key);

  @override
  State<BookmarksPage> createState() => _BookmarksPageState();
}

class _BookmarksPageState extends State<BookmarksPage> {
  List<ArticleModel> _list = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final b = await BookmarkService.getBookmarks();
    setState(() {
      _list = b;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Bookmarks')),
      body: _loading
          ? Center(child: CircularProgressIndicator())
          : _list.isEmpty
              ? Center(child: Text('No bookmarks'))
              : ListView.builder(
                  itemCount: _list.length,
                  itemBuilder: (ctx, i) {
                    final a = _list[i];
                    return ListTile(
                      leading: a.urlToImage != null && a.urlToImage!.isNotEmpty
                          ? Image.network(a.urlToImage!, width: 100, fit: BoxFit.cover, errorBuilder: (_, __, ___) => SizedBox(width: 100))
                          : null,
                      title: Text(a.title ?? ''),
                      subtitle: Text(a.description ?? '', maxLines: 2, overflow: TextOverflow.ellipsis),
                      onTap: () async {
                        await Navigator.push(context, MaterialPageRoute(builder: (_) => ArticleDetail(article: a)));
                        await _load(); // refresh after return
                      },
                    );
                  },
                ),
    );
  }
}
