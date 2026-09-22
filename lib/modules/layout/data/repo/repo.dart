import 'package:news_app/modules/layout/data/models/news_respone.dart';
import 'package:news_app/modules/layout/data/models/source_response.dart';

abstract class Repo {
  Future <List<Articles>> getNews(String source);
  Future<List<Sources>> getSource(String category);
}