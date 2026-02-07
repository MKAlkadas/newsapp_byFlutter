import 'package:flutter/material.dart';
import 'package:newsapp/api/news_api.dart';

import '../models/news.dart';

class DetailsScreen extends StatefulWidget {
  final int NewsId;

  DetailsScreen({super.key, required this.NewsId});

  @override
  _DetialsNewsState createState() => _DetialsNewsState();
}

class _DetialsNewsState extends State<DetailsScreen> {
  NewsApi _newsController = new NewsApi();

  late Future<News?> newsDetails;

  Future<News?> _LoadNews() async {
    return await _newsController.fetchNewsdetails(widget.NewsId);
  }

  Future<void> showdialog(String message) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Error'),
          content: SingleChildScrollView(
            child: ListBody(children: <Widget>[Text(message)]),
          ),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();
    newsDetails = _LoadNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('News Details'),
        actions: [
          IconButton(
            icon: Icon(Icons.share),
            onPressed: () {
              showdialog('Share functionality is not implemented yet.');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            FutureBuilder<News?>(
              future: newsDetails,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData) {
                  return Center(child: Text('No data found'));
                } else {
                  final newsItem = snapshot.data!;
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          child: Hero(
                            child: Image.network(newsItem.imageUrl),
                            tag: 'newsImage${newsItem.id}',
                          ),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Scaffold(
                                appBar: AppBar(title: Text('Full Image')),
                                body: Center(
                                  child: Hero(
                                    tag: 'newsImage${newsItem.id}',
                                    child: Image.network(newsItem.imageUrl),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(
                          newsItem.title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 16),
                        Text(newsItem.content),
                      ],
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
