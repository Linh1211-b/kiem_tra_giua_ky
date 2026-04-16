import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_model.dart';

class ApiService {
  static const String url = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<News>> fetchNews() async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        List<dynamic> body = jsonDecode(response.body);
        return body.take(20).map((item) => News.fromJson(item)).toList();
      } else {
        throw Exception("Lỗi kết nối server");
      }
    } catch (e) {
      throw Exception("Không có kết nối mạng");
    }
  }
}