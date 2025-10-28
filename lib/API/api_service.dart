import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/meal_model.dart';

class ApiService {
  // URL publik berisi daftar berita dummy, tidak butuh API key
  final String _baseUrl =
      'https://raw.githubusercontent.com/irfan-firdaus/newsapi-json/main/news.json';

  Future<List<NewsArticle>> fetchNews() async {
    final response = await http.get(Uri.parse(_baseUrl));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];
      return articles.map((e) => NewsArticle.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat berita: ${response.statusCode}');
    }
  }
}
