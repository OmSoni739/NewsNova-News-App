// //this is my all_news file modify it:
// // lib/pages/all_news.dart
// import 'package:NewsNova/models/article_model.dart';
// import 'package:NewsNova/models/slider_model.dart';
// import 'package:NewsNova/pages/articles_view.dart';
// import 'package:NewsNova/services/news.dart';
// import 'package:NewsNova/services/slider_data.dart';
// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:flutter/material.dart';

// class AllNews extends StatefulWidget {
//   // The "news" parameter will tell us if this page should show Breaking or Trending news
//   final String news;
//   AllNews({required this.news});

//   @override
//   State<AllNews> createState() => _AllNewsState();
// }

// class _AllNewsState extends State<AllNews> {
//   // Lists to store fetched news and slider data
//   List<sliderModel> sliders = [];
//   List<ArticleModel> articles = [];

//   @override
//   void initState() {
//     super.initState();

//     // Fetch the news data and refresh UI
//     fetchNews();

//     // Fetch the slider (Breaking News) data and refresh UI
//     getSlider();
//   }

//   // Fetch Trending News articles
//   Future<void> fetchNews() async {
//     News newsClass = News();
//     await newsClass.getNews(); // Call the service to get news articles
//     articles = newsClass.news; // Store the articles in the list
//     setState(() {}); // Refresh the screen after data is fetched
//   }

//   // Fetch Breaking News slider data
//   Future<void> getSlider() async {
//     Sliders slider = Sliders();
//     await slider.getSlider(); // Call the service to get slider news
//     sliders = slider.sliders; // Store in list
//     setState(() {}); //  Important: Refresh UI after data loads
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Check if data is still loading
//     bool isLoading = (widget.news == "Breaking" && sliders.isEmpty) ||
//         (widget.news != "Breaking" && articles.isEmpty);

//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: true,
//         centerTitle: true,
//         elevation: 2,
//         backgroundColor: Colors.white,
//         title: Text(
//           // Dynamically show page title
//           widget.news == "Breaking" ? "Breaking News" : "Trending News",
//           style: const TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             color: Colors.red,
//           ),
//         ),
//       ),

//       // Body of the screen
//       body: isLoading
//           // Show a loading spinner while fetching data
//           ? const Center(child: CircularProgressIndicator())
//           : Container(
//               margin: const EdgeInsets.symmetric(horizontal: 10),
//               child: ListView.builder(
//                 // Item count depends on the selected news type
//                 itemCount: widget.news == "Breaking"
//                     ? sliders.length
//                     : articles.length,
//                 itemBuilder: (context, index) {
//                   // Build an ArticleModel for this item so we can pass it to ArticleView
//                   final ArticleModel article = widget.news == "Breaking"
//                       ? sliders[index].toArticleModel()
//                       : articles[index];

//                   final image = article.urlToImage ?? '';
//                   final title = article.title ?? '';
//                   final desc = article.description ?? '';
//                   final url = article.url ?? '';

//                   // Return the news item widget
//                   return AllNewsSection(
//                     article: article,
//                   );
//                 },
//               ),
//             ),
//     );
//   }
// }

// // Widget to display each news card
// class AllNewsSection extends StatelessWidget {
//   final ArticleModel article;

//   const AllNewsSection({
//     Key? key,
//     required this.article,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final String image = article.urlToImage ?? '';
//     final String title = article.title ?? '';
//     final String desc = article.description ?? '';
//     final String url = article.url ?? '';

//     return GestureDetector(
//       // When user taps a news card → open article view
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (context) => ArticleView(
//               blogUrl: url,
//               article: article, // <-- pass ArticleModel so bookmark icon shows
//             ),
//           ),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//         child: Material(
//           elevation: 3,
//           borderRadius: BorderRadius.circular(12),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Container(
//               color: Colors.white,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Display news image
//                   CachedNetworkImage(
//                     imageUrl: image,
//                     width: double.infinity,
//                     height: 180,
//                     fit: BoxFit.cover,
//                     placeholder: (context, url) => Container(
//                       height: 180,
//                       color: Colors.grey[200],
//                       child: const Center(child: CircularProgressIndicator()),
//                     ),
//                     errorWidget: (context, url, error) => Container(
//                       height: 180,
//                       color: Colors.grey[300],
//                       child: const Icon(Icons.broken_image),
//                     ),
//                   ),

//                   // Title
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 10,
//                       vertical: 10,
//                     ),
//                     child: Text(
//                       title,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         fontSize: 17,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black,
//                       ),
//                     ),
//                   ),

//                   // Description
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10),
//                     child: Text(
//                       desc,
//                       maxLines: 3,
//                       overflow: TextOverflow.ellipsis,
//                       style: const TextStyle(
//                         fontSize: 14,
//                         fontWeight: FontWeight.w400,
//                         color: Colors.black87,
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// lib/pages/all_news.dart
import 'package:NewsNova/models/article_model.dart';
import 'package:NewsNova/models/slider_model.dart';
import 'package:NewsNova/pages/articles_view.dart';
import 'package:NewsNova/services/news.dart';
import 'package:NewsNova/services/slider_data.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class AllNews extends StatefulWidget {
  // The "news" parameter will tell us if this page should show Breaking or Trending news
  final String news;
  AllNews({required this.news});

  @override
  State<AllNews> createState() => _AllNewsState();
}

class _AllNewsState extends State<AllNews> {
  // Lists to store fetched news and slider data
  List<sliderModel> sliders = [];
  List<ArticleModel> articles = [];

  @override
  void initState() {
    super.initState();

    // Fetch the news data and refresh UI
    fetchNews();

    // Fetch the slider (Breaking News) data and refresh UI
    getSlider();
  }

  // Fetch Trending News articles
  Future<void> fetchNews() async {
    News newsClass = News();
    await newsClass.getNews(); // Call the service to get news articles
    articles = newsClass.news; // Store the articles in the list
    setState(() {}); // Refresh the screen after data is fetched
  }

  // Fetch Breaking News slider data
  Future<void> getSlider() async {
    Sliders slider = Sliders();
    await slider.getSlider(); // Call the service to get slider news
    sliders = slider.sliders; // Store in list
    setState(() {}); //  Important: Refresh UI after data loads
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : theme.primaryColor;
    final iconColor = isDark ? Colors.white : Colors.black;

    // Check if data is still loading
    bool isLoading = (widget.news == "Breaking" && sliders.isEmpty) ||
        (widget.news != "Breaking" && articles.isEmpty);

    return Scaffold(
      appBar: AppBar(
        // Use theme's background if available; otherwise default behavior
        backgroundColor: theme.appBarTheme.backgroundColor,
        centerTitle: true,
        elevation: theme.appBarTheme.elevation ?? 2,
        // Explicit leading so back icon is visible in both themes
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: iconColor),
          onPressed: () => Navigator.of(context).pop(),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
        ),
        title: Text(
          // Dynamically show page title
          widget.news == "Breaking" ? "Breaking News" : "Trending News",
          style: theme.appBarTheme.titleTextStyle ??
              TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: titleColor,
              ),
        ),
      ),

      // Body of the screen
      body: isLoading
          // Show a loading spinner while fetching data
          ? const Center(child: CircularProgressIndicator())
          : Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              child: ListView.builder(
                // Item count depends on the selected news type
                itemCount: widget.news == "Breaking"
                    ? sliders.length
                    : articles.length,
                itemBuilder: (context, index) {
                  // Build an ArticleModel for this item so we can pass it to ArticleView
                  final ArticleModel article = widget.news == "Breaking"
                      ? sliders[index].toArticleModel()
                      : articles[index];

                  // Return the news item widget
                  return AllNewsSection(article: article);
                },
              ),
            ),
    );
  }
}

// Widget to display each news card
class AllNewsSection extends StatelessWidget {
  final ArticleModel article;

  const AllNewsSection({
    Key? key,
    required this.article,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;

    final String image = article.urlToImage ?? '';
    final String title = article.title ?? '';
    final String desc = article.description ?? '';
    final String url = article.url ?? '';

    return GestureDetector(
      // When user taps a news card → open article view
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleView(
              blogUrl: url,
              article: article, // <-- pass ArticleModel so bookmark icon shows
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Material(
          elevation: 3,
          borderRadius: BorderRadius.circular(12),
          color: theme.cardColor,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              color: theme.cardColor,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Display news image
                  if (image.isNotEmpty)
                    CachedNetworkImage(
                      imageUrl: image,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        height: 180,
                        color: theme.cardColor,
                        child: const Center(child: CircularProgressIndicator()),
                      ),
                      errorWidget: (context, url, error) => Container(
                        height: 180,
                        color: isDark ? Colors.grey[800] : Colors.grey[300],
                        child: const Icon(Icons.broken_image),
                      ),
                    )
                  else
                    Container(
                      height: 180,
                      color: isDark ? Colors.grey[800] : Colors.grey[200],
                      child: const Icon(Icons.broken_image),
                    ),

                  // Title
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 10,
                    ),
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: theme.textTheme.titleMedium?.color ??
                                (isDark ? Colors.white : Colors.red),
                          ) ??
                          TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : Colors.red,
                          ),
                    ),
                  ),

                  // Description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      desc,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: 14,
                            color: theme.textTheme.bodyMedium?.color ??
                                (isDark ? Colors.grey[300] : Colors.black87),
                          ) ??
                          TextStyle(
                            fontSize: 14,
                            color: isDark ? Colors.grey[300] : Colors.black87,
                          ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
