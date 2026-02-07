import 'package:flutter/material.dart';
import '/api/news_api.dart';
import '/models/news.dart';

class DetialsSliver extends StatefulWidget {
  final int newsId;

  const DetialsSliver({super.key, required this.newsId});

  @override
  State<DetialsSliver> createState() => _DetialsSliverState();
}

class _DetialsSliverState extends State<DetialsSliver> {
  final NewsApi _newsController = NewsApi();
  late Future<News?> newsDetails;

  @override
  void initState() {
    super.initState();
    newsDetails = _loadNews();
  }

  Future<News?> _loadNews() async {
    return await _newsController.fetchNewsdetails(widget.newsId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<News?>(
        future: newsDetails,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData) {
            return const Center(child: Text('No data found'));
          }

          final newsItem = snapshot.data!;

          return CustomScrollView(
            slivers: [
              /// 🔹 Sliver AppBar with Image
              SliverAppBar(
                expandedHeight: 360,
                pinned: true,
                stretch: true,
                backgroundColor: const Color.fromARGB(255, 255, 255, 255),
                flexibleSpace: FlexibleSpaceBar(
                  title: Text(
                    newsItem.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF333333),
                    ),
                  ),
                  background: Image.network(
                    newsItem.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) =>
                        const Center(child: Icon(Icons.broken_image)),
                  ),
                ),
              ),

              /// 🔹 News Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Title (Full)
                      Text(
                        newsItem.title,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// Content
                      Text(
                        newsItem.content,
                        style: const TextStyle(fontSize: 16, height: 1.6),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
