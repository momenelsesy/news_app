import 'package:dio/dio.dart';

class DioService {
  static Dio dio = new Dio(
    BaseOptions(
      baseUrl: 'https://newsapi.org/v2/',
      headers: {"X-Api-Key": "6c1bad65f4ee4889b2a4fcfc87249fb0"},
    ),
  );
}
