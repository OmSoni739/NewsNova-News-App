// lib/pages/rate_us_page.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';

class RateUsPage extends StatefulWidget {
  const RateUsPage({super.key});

  @override
  State<RateUsPage> createState() => _RateUsPageState();
}

class _RateUsPageState extends State<RateUsPage>
    with SingleTickerProviderStateMixin {
  double rating = 0;

  late AnimationController _controller;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _scale = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submitRating() {
    final theme = Theme.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text("Thank you for your feedback!"),
        duration: const Duration(seconds: 2),
        backgroundColor:
            theme.brightness == Brightness.dark ? Colors.white : Colors.black,
        behavior: SnackBarBehavior.floating,
      ),
    );

    Future.delayed(const Duration(milliseconds: 900), () {
      Navigator.pop(context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      // dim behind popup; keep transparent for blur
      backgroundColor: Colors.black.withOpacity(0.25),

      body: Stack(
        children: [
          // background blur
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0)),
          ),

          // Center popup
          Center(
            child: ScaleTransition(
              scale: _scale,
              child: _buildPopup(theme, isDark),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPopup(ThemeData theme, bool isDark) {
    // popup background adapts to theme
    final Color popupBg = isDark ? const Color(0xFF1F1F1F) : Colors.white;
    final Color subtitleColor = isDark ? Colors.grey[300]! : Colors.black54;
    final Color titleColor = isDark ? Colors.white : Colors.black87;
    final Color buttonBg = isDark ? Colors.white : Colors.black;
    final Color buttonText = isDark ? Colors.black : Colors.white;

    return Container(
      width: 330,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: popupBg,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          // soft colored glow for light theme, subtle in dark
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.6) : Colors.cyanAccent.withOpacity(0.14),
            blurRadius: isDark ? 12 : 40,
            spreadRadius: isDark ? 0 : 4,
          ),
          BoxShadow(
            color: isDark ? Colors.black.withOpacity(0.45) : Colors.black.withOpacity(0.08),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Enjoying NewsNova?",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: titleColor,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Tap a star to rate us.\nYour feedback means a lot!",
            textAlign: TextAlign.center,
            style: TextStyle(color: subtitleColor),
          ),
          const SizedBox(height: 18),

          // Rating bar
          RatingBar.builder(
            initialRating: rating,
            minRating: 1,
            direction: Axis.horizontal,
            itemSize: 38,
            itemBuilder: (_, __) => Icon(
              Icons.star,
              color: Colors.amber.shade600,
            ),
            onRatingUpdate: (value) {
              setState(() {
                rating = value;
              });
            },
          ),

          const SizedBox(height: 20),

          // Rate Now button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: rating > 0 ? _submitRating : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: buttonBg,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                disabledBackgroundColor: isDark ? Colors.white12 : Colors.black12,
              ),
              child: Text(
                "Rate Now",
                style: TextStyle(color: buttonText, fontWeight: FontWeight.w600),
              ),
            ),
          ),

          // Skip
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Skip",
              style: TextStyle(color: subtitleColor),
            ),
          )
        ],
      ),
    );
  }
}
