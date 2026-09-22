import 'package:news_app/modules/layout/data/data_source/local_data_source.dart';
import 'package:news_app/modules/layout/data/data_source/remote_data_source.dart';
import 'package:news_app/modules/layout/data/models/news_respone.dart';
import 'package:news_app/modules/layout/data/models/source_response.dart';
import 'package:news_app/modules/layout/data/repo/repo.dart';
import 'package:dio/dio.dart';
import 'package:connectivity_plus/connectivity_plus.dart';


class RepoImpl extends Repo {
  RemoteDataSource remoteDataSource = RemotDataSourceImpl();
LocalDataSource localDataSource=LocalDataSourceImpl();
  @override
  Future<List<Articles>> getNews(String source) async {
    final List<ConnectivityResult> connectivityResult = await (Connectivity().checkConnectivity());


    try {
      if (connectivityResult.hasConnectivity) {
        var response = await remoteDataSource.getNews(source);
        if (response.statusCode == 200) {
          var data = NewsRespone.fromJson(response.data);
          await  localDataSource.saveArticles(response.data);
          return data.articles ?? [];
        } else {
          throw response.data['Something went wrong'];
        }
      }else {
        var data = await localDataSource.getArticle();
        var articles = NewsRespone.fromJson(data);
        return articles.articles ?? [];
      }

    } on DioException catch (e) {
      throw e.response?.data["massage"] ?? "something went wrong";
    } catch (e) {
      throw "something went wrong";
    }
  }

  @override
  Future<List<Sources>> getSource(String category) async {
    try {
      var response = await remoteDataSource.getSource(category);
      if (response.statusCode == 200) {
        var data = SourceResponse.fromJson(response.data);
        return data.sources ?? [];
      } else {
        throw response.data["Something went wrong"];
      }
    } on DioException catch (e) {
      throw e.response?.data["massage"] ?? "something went wrong";
    } catch (e) {
      throw "something went wrong";
    }
  }
}
