// lib/pages/article_view.dart
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:NewsNova/models/article_model.dart';
import 'package:NewsNova/services/bookmark_service.dart';

class ArticleView extends StatefulWidget {
  final String blogUrl;
  // optional ArticleModel — pass this when you want the bookmark icon enabled
  final ArticleModel? article;

  const ArticleView({
    required this.blogUrl,
    this.article,
    super.key,
  });

  @override
  State<ArticleView> createState() => _ArticleViewState();
}

class _ArticleViewState extends State<ArticleView> {
  WebViewController? _controller;
  bool _isBookmarked = false;
  bool _bmLoading = true;

  @override
  void initState() {
    super.initState();

    // Setup webview controller only when not on web platform.
    if (!kIsWeb) {
      final params = const PlatformWebViewControllerCreationParams();
      _controller = WebViewController.fromPlatformCreationParams(params)
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..loadRequest(Uri.parse(widget.blogUrl));
    } else {
      // On web, we'll open external browser instead of embedding a webview.
      // But still allow bookmark icon when article is passed.
      // Delay launching to ensure build completes.
      WidgetsBinding.instance.addPostFrameCallback((_) => _launchUrl(widget.blogUrl));
    }

    // If an ArticleModel was passed, load bookmark state.
    if (widget.article != null) _loadBookmarkState();
    else _bmLoading = false;
  }

  Future<void> _loadBookmarkState() async {
    final isBm = await BookmarkService.isBookmarked(widget.article?.url);
    setState(() {
      _isBookmarked = isBm;
      _bmLoading = false;
    });
  }

  Future<void> _toggleBookmark() async {
    if (widget.article == null) return;
    setState(() => _bmLoading = true);
    final newState = await BookmarkService.toggleBookmark(widget.article!);
    setState(() {
      _isBookmarked = newState;
      _bmLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(newState ? 'Saved to bookmarks' : 'Removed from bookmarks'),
      duration: const Duration(milliseconds: 900),
    ));
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not open url')));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Use a white AppBar in your screenshot — make icon color visible (black)
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 2,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black), // ensure back button is black
        title: RichText(
          text: const TextSpan(
            children: [
              TextSpan(
                text: "News",
                style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold),
              ),
              TextSpan(
                text: "Nova",
                style: TextStyle(color: Colors.red, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        actions: [
          // only show bookmark icon if widget.article is provided
          if (widget.article != null)
            Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: _bmLoading
                  ? const Center(child: SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2)))
                  : IconButton(
                      icon: Icon(_isBookmarked ? Icons.bookmark : Icons.bookmark_border),
                      color: Colors.black, // visible on white
                      tooltip: _isBookmarked ? 'Remove bookmark' : 'Save bookmark',
                      onPressed: _toggleBookmark,
                    ),
            ),
        ],
      ),
      body: kIsWeb
          ? const Center(child: Text("Opening in browser..."))
          : _controller == null
              ? const Center(child: CircularProgressIndicator())
              : WebViewWidget(controller: _controller!),
    );
  }
}
