import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:social_network_jsonplaceholder/core/network/network_provider/network_provider.dart';
import 'package:social_network_jsonplaceholder/features/posts/data/repository/post_repository.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/comment_model/comment_model.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

part 'post_provider.g.dart';

@riverpod
PostRepository postRepository(Ref ref){
  return PostRepository(dio: ref.watch(networkProvider));
}

@riverpod
Future<List<PostModel>> posts(Ref ref){
  return ref.watch(postRepositoryProvider).getPosts();
}

@riverpod
Future<List<CommentModel>> comments(Ref ref, int postId){
  return ref.watch(postRepositoryProvider).getCommentsById(postId);
}


@riverpod
Future<List<PostModel>> postsByUserId(Ref ref, int userId){
  return ref.watch(postRepositoryProvider).getPostsByUserId(userId);
}