import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/news.dart';

class NewsApi {
  static const String baseUrl =
      'http://10.0.2.2/CrudPhp/api/news.php?action=read';
  //   'https://crudphp.rf.gd/api/news.php?action=read';

  Future<List<News>> fetchNews() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      final List<dynamic> newsJson = jsonDecode(response.body);
      return newsJson.map((json) => News.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load news');
    }
  }

  Future<News?> fetchNewsdetails(int id) async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2/CrudPhp/api/news.php?action=single&id=$id'),
    );
    if (response.statusCode == 200) {
      final Map<String, dynamic> newsJson = jsonDecode(response.body);
      return News.fromJson(newsJson);
    } else {
      throw Exception('Failed to load news details');
    }
  }
}
