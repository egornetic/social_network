
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_network_jsonplaceholder/core/network/dio_client.dart';

final networkProvider = Provider<Dio>((ref){
  return DioClient().dio;
});