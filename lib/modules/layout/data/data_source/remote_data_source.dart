import 'package:dio/dio.dart';

import '../../../../core/network/dio_service.dart';
abstract class  RemoteDataSource {
  Future<Response> getNews(String source);
  Future<Response> getSource(String category);

}

class RemotDataSourceImpl extends RemoteDataSource{
  @override
  Future<Response<dynamic>> getNews(String source) {
  return DioService.dio.get(
    'everything',
    queryParameters: {"sources": source },
  );
  }

  @override
  Future<Response<dynamic>> getSource(String category) {
   return DioService.dio.get("top-headlines/sources",queryParameters: {"category":category});
  }

}