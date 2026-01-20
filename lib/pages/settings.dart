// lib/pages/settings_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:NewsNova/providers/theme_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool breakingNewsEnabled = true;
  String selectedFontSize = "Medium";

  @override
  Widget build(BuildContext context) {
    // Get ThemeProvider from the widget tree
    final themeProv = Provider.of<ThemeProvider>(context);

    // Map provider's ThemeMode to the label we show in dropdown
    final currentLabel = _labelFromMode(themeProv.mode);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Settings"),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text("Appearance", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),

          _buildDropDownTile(
            title: "Theme Mode",
            value: currentLabel,
            items: const ["Light", "Dark", "System"],
            onChange: (value) {
              if (value == null) return;
              final mode = _modeFromLabel(value);
              // update provider (persists automatically)
              themeProv.setTheme(mode);
              // simple visual feedback
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Theme set to $value'), duration: const Duration(milliseconds: 700)),
              );
            },
          ),

          const SizedBox(height: 20),
          const Divider(),

          const Text("Notifications", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),

          SwitchListTile(
            title: const Text("Get notified instantly"),
            value: breakingNewsEnabled,
            onChanged: (value) {
              setState(() => breakingNewsEnabled = value);
            },
            activeColor: Colors.deepPurple,
          ),

          const SizedBox(height: 20),
          const Divider(),

          const Text("App Info", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),

          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined),
            title: const Text("Privacy Policy"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.article_outlined),
            title: const Text("Terms & Conditions"),
            onTap: () {},
          ),

          ListTile(
            leading: const Icon(Icons.share),
            title: const Text("Share App"),
            onTap: () {
              Share.share("Check out NewsNova - the fastest news app! Download now 📲");
            },
          ),
        ],
      ),
    );
  }

  // DROPDOWN BUILDER
  Widget _buildDropDownTile({
    required String title,
    required String value,
    required List<String> items,
    required Function(String?) onChange,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: title,
          border: InputBorder.none,
        ),
        value: value,
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: onChange,
      ),
    );
  }

  static ThemeMode _modeFromLabel(String label) {
    switch (label.toLowerCase()) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  static String _labelFromMode(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
      case ThemeMode.system:
      default:
        return 'System';
    }
  }
}
