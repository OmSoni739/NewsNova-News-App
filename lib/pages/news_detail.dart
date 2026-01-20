import 'package:flutter/material.dart';
import 'package:NewsNova/models/article_model.dart';
import 'package:NewsNova/services/bookmark_service.dart';
import 'package:url_launcher/url_launcher.dart';


class ArticleDetail extends StatefulWidget {
  final ArticleModel article;
  final String fallbackAssetPath;

  const ArticleDetail({
    Key? key,
    required this.article,
    this.fallbackAssetPath = 'assets/images/fallback.png',
  }) : super(key: key);

  @override
  State<ArticleDetail> createState() => _ArticleDetailState();
}

class _ArticleDetailState extends State<ArticleDetail> {
  bool _bookmarked = false;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadBookmark();
  }

  Future<void> _loadBookmark() async {
    final isBm = await BookmarkService.isBookmarked(widget.article.url);
    setState(() {
      _bookmarked = isBm;
      _loading = false;
    });
  }

  Future<void> _onToggle() async {
    setState(() => _loading = true);
    final newState = await BookmarkService.toggleBookmark(widget.article);
    setState(() {
      _bookmarked = newState;
      _loading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(newState ? 'Saved to bookmarks' : 'Removed from bookmarks'), duration: Duration(milliseconds: 900)),
    );
  }

  Widget _buildImage() {
    final url = widget.article.urlToImage ?? '';
    if (url.isEmpty) {
      return Image.asset(widget.fallbackAssetPath, fit: BoxFit.cover);
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Image.asset(widget.fallbackAssetPath, fit: BoxFit.cover),
      loadingBuilder: (ctx, child, progress) {
        if (progress == null) return child;
        return SizedBox(height: 220, child: Center(child: CircularProgressIndicator()));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.article;
    return Scaffold(
      appBar: AppBar(
        title: Text('Article'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: _loading
                ? Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))
                : IconButton(
                    tooltip: _bookmarked ? 'Remove bookmark' : 'Save bookmark',
                    icon: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border),
                    onPressed: _onToggle,
                  ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(aspectRatio: 16 / 9, child: _buildImage()),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(a.title ?? '', style: Theme.of(context).textTheme.titleLarge),
                SizedBox(height: 8),
                Text(a.description ?? ''),
                SizedBox(height: 12),
                //if ((a.content ?? '').isNotEmpty) Text(a.content!),
                SizedBox(height: 20),
                ElevatedButton(
                  child: Text('Open Source'),
                  onPressed: () {
                    launchUrl(Uri.parse(a.url!));

                  },
                ),
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
