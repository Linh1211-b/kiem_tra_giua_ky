import 'package:flutter/material.dart';
import '../models/news_model.dart';
import '../services/api_service.dart';

class NewsProvider with ChangeNotifier {
  List<News> _allNews = [];
  List<News> _displayNews = [];
  List<News> _favoriteNews = [];
  bool _isLoading = false;

  List<News> get displayNews => _displayNews;
  List<News> get favoriteNews => _favoriteNews;
  bool get isLoading => _isLoading;

  Future<void> loadNews() async {
    _isLoading = true;
    notifyListeners();
    try {
      _allNews = await ApiService().fetchNews();
      _displayNews = _allNews;
    } catch (e) {
      rethrow;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void searchNews(String query) {
    _displayNews = _allNews
        .where((news) => news.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
    notifyListeners();
  }

  void toggleFavorite(News news) {
    if (_favoriteNews.contains(news)) {
      _favoriteNews.remove(news);
    } else {
      _favoriteNews.add(news);
    }
    notifyListeners();
  }

  bool isFavorite(News news) => _favoriteNews.contains(news);
}