
import 'package:dio/dio.dart';
import 'package:social_network_jsonplaceholder/core/network/dio_client.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';
import 'package:social_network_jsonplaceholder/features/users/domain/models/user_model.dart';

class UserRepository {
  final Dio _dio;

  UserRepository({required this._dio});

  Future<List<UserModel>> getUsers() async{
    final response = await _dio.get("/users");
    return (response.data as List).map((s) => UserModel.fromJson(s)).toList();
  }
} 