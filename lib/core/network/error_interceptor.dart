import 'package:dio/dio.dart';

class ErrorInterceptor extends Interceptor{
  
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler){
    handler.next(options);
  }


  @override
  void onResponse(Response responce, ResponseInterceptorHandler handler){
    handler.next(responce);
  }
  
  @override
  void onError(DioException err, ErrorInterceptorHandler handler){
    handler.next(err);
  }
}