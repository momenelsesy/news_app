import 'package:news_app/modules/layout/data/models/news_respone.dart';
import 'package:news_app/modules/layout/persentation/view_model/news_provider.dart';

import '../../../core/network/dio_service.dart';
import 'package:dio/dio.dart';

import '../data/models/source_response.dart';

class ApiService {
  static Future<List<Articles>> getNews(String source) async {
    try {
      var respones = await DioService.dio.get(
        'everything',
        queryParameters: {"sources": source},
      );
      if (respones.statusCode == 200) {
        var data = NewsRespone.fromJson(respones.data);
        return data.articles ?? [];
      } else {
        throw respones.data['Something went wrong'];
      }
    } on DioException catch (e) {
      throw e.response?.data["massage"] ?? "something went wrong";
    } catch (e) {
      print(e);
      throw "something went wrong";
    }
  }

  static Future<List<Sources>> getSource(String category) async {
    try {
      var response = await DioService.dio.get(
        "top-headlines/sources",
        queryParameters: {"category": category},
      );
      if (response.statusCode == 200) {
        var data = SourceResponse.fromJson(response.data);
        return data.sources ?? [];
      } else {
        throw response.data["Something went wrong"];
      }
    } on DioException catch (e) {
      throw e.response?.data["massage"] ?? "something went wrong";
    } catch (e) {
      print(e);
      throw "something went wrong";
    }
  }

  static Future<NewsRespone> searchNews({required String searchQuery}) async {
    try {
      var respones = await DioService.dio.get(
        'everything',
        queryParameters: {"q": searchQuery},
      );
      if (respones.statusCode == 200) {
        var data = NewsRespone.fromJson(respones.data);
        return data;
      } else {
        throw respones.data['Something went wrong'];
      }
    } on DioException catch (e) {
      throw e.response?.data["massage"] ?? "something went wrong";
    } catch (e) {
      print(e);
      throw "something went wrong";
    }
  }
}
