import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          // Modern AppBar with gradient and logo
          SliverAppBar(
            pinned: true,
            expandedHeight: 260,
            backgroundColor: Colors.black,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                "About Us",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.black, Colors.red],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  Center(
                    child: Image.asset(
                      'images/newsnova.png', // your logo
                      fit: BoxFit.contain,
                      width: 150,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Main content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildCard(
                    "NewsNova",
                    "NewsNova is your one-stop destination for staying informed, empowered, and ahead in today’s fast-paced world. "
                        "Our mission is simple — to bring you the latest, most reliable, and unbiased news from across the globe, right at your fingertips.",
                  ),
                  const SizedBox(height: 16),
                  _buildCard(
                    "What We Offer",
                    "We understand that news is not just about headlines — it’s about stories that shape our world. From breaking news alerts to in-depth articles, "
                        "from politics and technology to entertainment and sports, NewsNova covers it all. Our smart categorization ensures you can explore topics "
                        "that matter most to you without the clutter.",
                  ),
                  const SizedBox(height: 16),
                  _buildCard(
                    "Our Vision",
                    "With a clean, modern design and intuitive navigation, NewsNova offers a seamless reading experience. "
                        "Stay updated with real-time notifications, bookmark your favorite articles for later, and personalize your feed to match your interests.",
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Modern Card Widget
  Widget _buildCard(String title, String content) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: GoogleFonts.openSans(
              fontSize: 15,
              height: 1.6,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
