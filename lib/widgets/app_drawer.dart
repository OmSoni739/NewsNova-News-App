import 'package:flutter/material.dart';
import 'package:NewsNova/pages/profile.dart';
import 'package:NewsNova/pages/bookmarks.dart';
import 'package:NewsNova/pages/settings.dart';
import 'package:NewsNova/pages/about_us.dart';
import 'package:NewsNova/pages/rate_us.dart';
import 'package:NewsNova/pages/logout.dart';

class AppDrawer extends StatelessWidget {
  final String currentPage;

  const AppDrawer({Key? key, required this.currentPage}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.only(
        topRight: Radius.circular(30),
        bottomRight: Radius.circular(30),
      ),
      child: Drawer(
        elevation: 8,
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1E293B), Color(0xFF334155)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 50),
              // 🔹 Animated Drawer Tiles
              Expanded(
                child: ListView(
                  padding: EdgeInsets.zero,
                  children: [
                    _buildDrawerTile(
                      context,
                      icon: Icons.person,
                      title: 'Profile',
                      destination: const ProfilePage(),
                      selected: currentPage == 'Profile',
                    ),
                    _buildDrawerTile(
                      context,
                      icon: Icons.bookmark,
                      title: 'Bookmarks',
                      destination: const BookmarksPage(),
                      selected: currentPage == 'Bookmarks',
                    ),
                    _buildDrawerTile(
                      context,
                      icon: Icons.settings,
                      title: 'Settings',
                      destination: const SettingsPage(),
                      selected: currentPage == 'Settings',
                    ),
                    _buildDrawerTile(
                      context,
                      icon: Icons.info_outline,
                      title: 'About Us',
                      destination: const AboutUsPage(),
                      selected: currentPage == 'About Us',
                    ),
                    ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.star_rate,
                          color: Colors.white70,
                        ),
                      ),
                      title: const Text(
                        "Rate Us",
                        style: TextStyle(color: Colors.white70),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            opaque: false,
                            pageBuilder: (_, __, ___) => const RateUsPage(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              // 🔹 Footer
              const Padding(
                padding: EdgeInsets.all(12.0),
                child: Text(
                  "⚡ NewsNova v1.0",
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDrawerTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget destination,
    required bool selected,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 1, vertical: 4),
      decoration: BoxDecoration(
        color: selected ? Colors.white.withOpacity(0.15) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: selected ? Colors.redAccent : Colors.white12,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: selected ? Colors.white : Colors.white70),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: selected ? Colors.white : Colors.white70,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: () {
          Navigator.pop(context); // close drawer
          if (!selected) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => destination),
            );
          }
        },
      ),
    );
  }
}
