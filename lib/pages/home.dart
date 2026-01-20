// lib/pages/home.dart
import 'package:NewsNova/pages/all_news.dart' show AllNews;
import 'package:NewsNova/pages/category_news.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:NewsNova/models/article_model.dart';
import 'package:NewsNova/models/category_model.dart';
import 'package:NewsNova/services/data.dart';
import 'package:flutter/material.dart';
import 'package:NewsNova/models/slider_model.dart';
import 'package:NewsNova/services/slider_data.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:NewsNova/services/news.dart';
import 'package:NewsNova/pages/articles_view.dart';
import 'package:NewsNova/widgets/app_drawer.dart';
import 'package:NewsNova/services/bookmark_service.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late Future<void> _newsFuture;
  List<CategoryModel> categories = [];
  List<sliderModel> sliders = [];
  List<ArticleModel> articles = [];
  int activeIndex = 0;

  // ✅ fallback image (you can replace with your own asset or URL)
  static const String fallbackImage =
      "https://via.placeholder.com/300x200.png?text=No+Image";

  @override
  void initState() {
    super.initState();
    categories = getCategories();
    getSlider();
    _newsFuture = fetchNews();
  }

  Future<void> fetchNews() async {
    News newsClass = News();
    await newsClass.getNews();
    articles = newsClass.news;
  }

  Future<void> getSlider() async {
    Sliders slider = Sliders();
    await slider.getSlider();
    sliders = slider.sliders;
  }

  @override
  Widget build(BuildContext context) {
    // Theme-aware values
    final theme = Theme.of(context);
    final scaffoldBg = theme.scaffoldBackgroundColor;
    final cardBg = theme.cardColor;
    final primary = theme.primaryColor;
    final textTheme = theme.textTheme;

    return Scaffold(
      drawer: const AppDrawer(currentPage: 'Home'),
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        elevation: 2,
        // do not hardcode backgroundColor — let AppBarTheme from MaterialApp control it
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "News",
                style: textTheme.titleLarge?.copyWith(
                  color: theme.brightness == Brightness.dark ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ) ??
                    TextStyle(
                      color: theme.brightness == Brightness.dark ? Colors.white : Colors.black,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              TextSpan(
                text: "Nova",
                style: TextStyle(
                    color: primary, fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      body: FutureBuilder(
        future: _newsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
                child: Text("Failed to load news",
                    style: textTheme.bodyMedium));
          } else {
            return RefreshIndicator(
              onRefresh: fetchNews,
              color: primary,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    buildCategoryList(theme),
                    const SizedBox(height: 10),
                    buildSectionHeader("Breaking News!", "Breaking", theme),
                    const SizedBox(height: 8),
                    buildSlider(),
                    const SizedBox(height: 20),
                    Center(child: buildIndicator()),
                    const SizedBox(height: 20),
                    buildSectionHeader("Trending News!", "Trending", theme),
                    buildArticleList(),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }

  // Pass ThemeData where useful
    Widget buildCategoryList(ThemeData theme) => Container(
        height: 110,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: ListView.builder(
          itemCount: categories.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final cat = categories[index];
            final imagePath = cat.image ?? '';
            final label = cat.categoryName ?? '';

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        CategoryNews(name: label),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(right: 12),
                width: 130,
                height: 100,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Image (network or asset)
                      if (imagePath.startsWith('http'))
                        CachedNetworkImage(
                          imageUrl: imagePath,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(color: theme.cardColor),
                          errorWidget: (_, __, ___) => Container(color: theme.cardColor),
                        )
                      else
                        Image.asset(
                          imagePath.isNotEmpty ? imagePath : 'assets/images/category_fallback.png',
                          fit: BoxFit.cover,
                        ),

                      // Bottom dark gradient for readable text
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 40,
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Colors.transparent, Colors.black54],
                            ),
                          ),
                        ),
                      ),

                      // Centered label (over the gradient)
                      Positioned(
                        left: 8,
                        right: 8,
                        bottom: 8,
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.6),
                                offset: const Offset(0, 1),
                                blurRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // subtle dark overlay in dark mode to desaturate bright images
                      if (Theme.of(context).brightness == Brightness.dark)
                        Container(
                          color: Colors.black26,
                        ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      );


  Widget buildSectionHeader(String title, String sectionType, ThemeData theme) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                color: theme.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 20.0,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AllNews(news: sectionType),
                  ),
                );
              },
              child: Text(
                "View All",
                style: TextStyle(
                    color: theme.colorScheme.secondary,
                    fontWeight: FontWeight.w500,
                    fontSize: 15.0,
                    decoration: TextDecoration.underline,
                    decorationColor: theme.colorScheme.secondary),
              ),
            ),
          ],
        ),
      );

  Widget buildSlider() => CarouselSlider.builder(
        itemCount: sliders.length,
        itemBuilder: (context, index, realIndex) => buildImage(
          (sliders[index].urlToImage != null &&
                  sliders[index].urlToImage!.startsWith("http"))
              ? sliders[index].urlToImage!
              : fallbackImage,
          index,
          sliders[index].title ?? '',
        ),
        options: CarouselOptions(
          height: 220,
          autoPlay: true,
          enlargeCenterPage: true,
          enlargeStrategy: CenterPageEnlargeStrategy.height,
          onPageChanged: (index, reason) => setState(() => activeIndex = index),
        ),
      );

  Widget buildIndicator() => AnimatedSmoothIndicator(
        activeIndex: activeIndex,
        count: sliders.length,
        effect: const ExpandingDotsEffect(
          dotHeight: 10,
          dotWidth: 10,
          activeDotColor: Colors.red,
          dotColor: Colors.grey,
        ),
      );

  Widget buildArticleList() => ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: articles.length,
        itemBuilder: (context, index) => BlogTile(
          article: articles[index], // <-- pass the ArticleModel here
        ),
      );

  Widget buildImage(String image, int index, String name) {
    return GestureDetector(
      onTap: () {
        final s = sliders[index];
        final articleUrl = s.url;
        if (articleUrl != null && articleUrl.isNotEmpty) {
          // convert sliderModel to ArticleModel using helper
          final ArticleModel sliderArticle = s.toArticleModel();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ArticleView(
                blogUrl: sliderArticle.url ?? '',
                article: sliderArticle, // <-- pass ArticleModel so bookmark icon shows
              ),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          // subtle shadow that works in light and dark
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black26,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: CachedNetworkImage(
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                imageUrl: image,
                placeholder: (context, url) => SizedBox(
                  height: 220,
                  child: Center(child: CircularProgressIndicator()),
                ),
                errorWidget: (context, url, error) => Image.network(
                  fallbackImage,
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 220,
                ),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.transparent, Colors.black54],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  ),
                ),
                child: Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --------------------- BlogTile ---------------------
class BlogTile extends StatelessWidget {
  final ArticleModel article;

  const BlogTile({
    required this.article,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    // read fields from the ArticleModel
    final theme = Theme.of(context);
    final String imageURL = (article.urlToImage != null && article.urlToImage!.startsWith("http"))
        ? article.urlToImage!
        : _HomeState.fallbackImage;
    final String title = article.title ?? '';
    final String desc = article.description ?? '';
    final String url = article.url ?? '';

    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ArticleView(
            blogUrl: url,
            article: article, // <-- pass the ArticleModel to show bookmark icon
          ),
        ),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: theme.cardColor, // theme-aware card background
          boxShadow: [
            BoxShadow(
              color: theme.brightness == Brightness.dark ? Colors.black54 : Colors.grey.shade300,
              blurRadius: 6,
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(15),
                bottomLeft: Radius.circular(15),
              ),
              child: CachedNetworkImage(
                imageUrl: imageURL, // ✅ sanitized above
                width: 120,
                height: 100,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 120,
                  height: 100,
                  color: theme.brightness == Brightness.dark ? Colors.grey[800] : Colors.grey.shade200,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => Image.network(
                  _HomeState.fallbackImage,
                  fit: BoxFit.cover,
                  width: 120,
                  height: 100,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 8.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold) ??
                          const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      desc,
                      style: theme.textTheme.bodyMedium?.copyWith(color: theme.textTheme.bodyMedium?.color) ??
                          TextStyle(color: theme.brightness == Brightness.dark ? Colors.grey[300] : Colors.grey[700], fontSize: 13),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
