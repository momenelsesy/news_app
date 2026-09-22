import '../../../../core/service/local_service.dart';

abstract class LocalDataSource {
  Future<void> saveArticles(dynamic articles);
  Future<dynamic> getArticle();
}

class LocalDataSourceImpl extends LocalDataSource {
  LocalService localService = LocalService();
  @override
  Future<dynamic> getArticle() async{
    var collection = await localService.getCollectionRef();
    var newsBox = await collection.openBox<dynamic>("news");
   return  newsBox.get("articles");

  }

  @override
  Future<void> saveArticles(dynamic articles) async {
    var collection = await localService.getCollectionRef();
    var newsBox = await collection.openBox<dynamic>("news");
    await newsBox.put("articles", articles);
    collection.close();
  }
}
