import 'package:flutter/material.dart';
import 'package:news_app/main.dart';

import '../../../../core/category/app_category.dart';
import '../../data/models/source_response.dart';
import '../../service/api_service.dart';
import '../../data/models/news_respone.dart';

class NewsProvider extends ChangeNotifier {
  AppCategory? selectedCategory;
  List<Sources> sources = [];
  List<Articles> articles = [];
  Sources? source;
  NewsState sourceState = NewsState.initial;
  NewsState articleState = NewsState.initial;


  void backToHome() {
    selectedCategory = null;
    source = null;
    articles = [];
    sources = [];
    notifyListeners();
    Navigator.of(navigatorKey.currentContext!).pop();
  }

  void changeCategory(AppCategory category) {
    selectedCategory = category;
    notifyListeners();
  }

  Future<void> getNews() async {
articleState=NewsState.loading;
    notifyListeners();
  try{
    articles = await ApiService.getNews(source!.id!);
    articleState=NewsState.success;
    notifyListeners();
  }catch(e){
    articleState=NewsState.error;
    notifyListeners();
  }
  }

  Future<void> getSources() async {
    sourceState=NewsState.loading;
    notifyListeners();
    try{
  sources = await ApiService.getSource(selectedCategory!.id);
  source = sources.first;
  getNews();
  sourceState=NewsState.success;
  notifyListeners();
}catch (e){
      sourceState=NewsState.error;
  notifyListeners();
    }



  }

  void changeSource(index) {
    source = sources[index];
    getNews();
    notifyListeners();
  }
}

enum NewsState { loading, error, success, initial }
