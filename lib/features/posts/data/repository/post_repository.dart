
import 'package:dio/dio.dart';
import 'package:social_network_jsonplaceholder/core/network/dio_client.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/comment_model/comment_model.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

class PostRepository {
  final Dio _dio;

  PostRepository({required this._dio});

  Future<List<PostModel>> getPosts() async{
    final response = await _dio.get("/posts");
    return (response.data as List).map((o) => PostModel.fromJson(o)).toList();
  }

  Future<List<PostModel>> getPostsByUserId(int userId) async{
    final response = await _dio.get(
      "/posts",
      queryParameters: {"userId": userId}
    );
    return (response.data as List).map((o) => PostModel.fromJson(o)).toList();
  }

  Future<List<CommentModel>> getCommentsById(int postId)async{
    final response = await _dio.get(
      "/comments",
      queryParameters: {"postId": postId},
    );
    return (response.data as List).map((o) => CommentModel.fromJson(o)).toList();
  }
} 