import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<dynamic> _articles = [];
  bool _loading = true;
  bool _showUsers = false; // 👈 Toggle between users/news view

  // 📰 Fetch news from NewsAPI
  Future<void> _fetchNews() async {
    const apiKey = 'YOUR_NEWSAPI_KEY'; // Replace with your actual key
    const url =
        'https://newsapi.org/v2/top-headlines?country=in&pageSize=10&apiKey=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          _articles = data['articles'];
          _loading = false;
        });
      } else {
        throw Exception('Failed to load news');
      }
    } catch (e) {
      setState(() {
        _loading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  // ⭐ Save selected article to Firestore
  Future<void> _addToFeatured(Map<String, dynamic> article) async {
    try {
      await _firestore.collection('featured_articles').add({
        'title': article['title'] ?? '',
        'description': article['description'] ?? '',
        'url': article['url'] ?? '',
        'urlToImage': article['urlToImage'] ?? '',
        'source': article['source']?['name'] ?? '',
        'publishedAt': article['publishedAt'] ?? DateTime.now().toString(),
        'timestamp': FieldValue.serverTimestamp(),
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Added to featured news ✅')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving article: $e')),
      );
    }
  }

  // 🔓 Logout
  Future<void> _logout() async {
    await _auth.signOut();
    if (mounted) Navigator.pop(context);
  }

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  // 👥 Show all users from Firestore
  Widget _buildUserList() {
    return StreamBuilder<QuerySnapshot>(
      stream: _firestore.collection('users').orderBy('createdAt', descending: true).snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return const Center(child: Text('No registered users found.'));
        }

        final users = snapshot.data!.docs;

        return ListView.builder(
          itemCount: users.length,
          itemBuilder: (context, index) {
            final user = users[index].data() as Map<String, dynamic>;
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.person, color: Colors.deepPurple),
                title: Text(user['email'] ?? 'Unknown'),
                subtitle: Text('Joined: ${user['createdAt']?.toDate().toString().split(" ").first ?? "N/A"}'),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_showUsers ? '👥 Registered Users' : '📰 NewsNova Admin Dashboard'),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
            icon: Icon(_showUsers ? Icons.article : Icons.people),
            tooltip: _showUsers ? 'Show News' : 'Show Users',
            onPressed: () {
              setState(() {
                _showUsers = !_showUsers;
              });
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: _showUsers
          ? _buildUserList() // 👈 shows Firestore users
          : _loading
              ? const Center(child: CircularProgressIndicator())
              : _articles.isEmpty
                  ? const Center(child: Text('No news found.'))
                  : RefreshIndicator(
                      onRefresh: _fetchNews,
                      child: ListView.builder(
                        itemCount: _articles.length,
                        itemBuilder: (context, index) {
                          final article = _articles[index];
                          final imageUrl = article['urlToImage'] ?? '';
                          final title = article['title'] ?? 'No title';
                          final desc = article['description'] ?? '';

                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                            elevation: 4,
                            child: ListTile(
                              leading: imageUrl.isNotEmpty
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(8),
                                      child: Image.network(
                                        imageUrl,
                                        width: 60,
                                        height: 60,
                                        fit: BoxFit.cover,
                                      ),
                                    )
                                  : const Icon(Icons.image_not_supported,
                                      size: 40, color: Colors.white),
                              title: Text(
                                title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              subtitle: Text(
                                desc,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: IconButton(
                                icon: const Icon(Icons.star_border,
                                    color: Colors.deepPurple),
                                onPressed: () => _addToFeatured(article),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
      floatingActionButton: !_showUsers
          ? FloatingActionButton.extended(
              onPressed: _fetchNews,
              icon: const Icon(Icons.refresh),
              label: const Text('Reload'),
              backgroundColor: Colors.red,
            )
          : null,
    );
  }
}
