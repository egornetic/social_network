import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:social_network_jsonplaceholder/core/network/error_interceptor.dart';

class DioClient {
  final Dio dio;

  DioClient() : dio = Dio(
    BaseOptions(
      baseUrl: dotenv.env['API_BASE_URL']!,
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),  
    ),
  ){
    dio.interceptors.add(ErrorInterceptor());
    dio.interceptors.add(LogInterceptor(request: true, responseBody: true, requestUrl: true, requestBody: true));
  }

}