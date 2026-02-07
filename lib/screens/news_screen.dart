import 'package:flutter/material.dart';
import 'package:newsapp/screens/details_screen.dart';
import 'package:newsapp/screens/detial_sliver.dart';
import 'package:shared_preferences/shared_preferences.dart'
    show SharedPreferences;
import '../api/news_api.dart';
import '../models/news.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<News>> _newsFuture;
  String? _userName;

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _userName = prefs.getString('user_name');
    });
  }

  @override
  void initState() {
    super.initState();
    _newsFuture = NewsApi().fetchNews();
    _loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            UserAccountsDrawerHeader(
              accountName: Text(_userName ?? 'Guest'),
              accountEmail: null,
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Text(
                  (_userName != null && _userName!.isNotEmpty)
                      ? _userName![0].toUpperCase()
                      : 'G',
                  style: TextStyle(fontSize: 40.0),
                ),
              ),
            ),
            ListTile(
              leading: Icon(Icons.logout),
              title: Text('Logout'),
              onTap: () async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('is_logged_in', false);
                Navigator.of(context).pushReplacementNamed('/login');
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: const Text('News')),
      body: Scrollbar(
        child: FutureBuilder<List<News>>(
          future: _newsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No news available'));
            } else {
              final newsList = snapshot.data!;
              return RefreshIndicator(
                onRefresh: () async {
                  setState(() {
                    _newsFuture = NewsApi().fetchNews();
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: ListView.builder(
                    itemCount: newsList.length,
                    itemBuilder: (context, index) {
                      final news = newsList[index];
                      return Card(
                        child: Column(
                          children: [
                            Image(image: NetworkImage(news.imageUrl)),
                            ListTile(
                              title: Text(news.title),
                              subtitle: Text(news.content),

                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      //DetialsSliver(newsId: news.id),
                                      DetailsScreen(NewsId: news.id),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
