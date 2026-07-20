

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:social_network_jsonplaceholder/core/network/network_provider/network_provider.dart';
import 'package:social_network_jsonplaceholder/features/users/data/user_repository.dart';
import 'package:social_network_jsonplaceholder/features/users/domain/models/user_model.dart';

part 'user_provider.g.dart';

@riverpod
UserRepository userRepository(Ref ref){
  return UserRepository(dio: ref.watch(networkProvider));
}

@riverpod
Future<List<UserModel>> users(Ref ref){
  return ref.watch(userRepositoryProvider).getUsers();
}