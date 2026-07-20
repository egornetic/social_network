import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:social_network_jsonplaceholder/core/storage/favorites_local_data_source.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

part 'favorites_provider.g.dart';

@riverpod
FavoritesLocalDataSource favoritesLocalDataSource(Ref ref) {
  return FavoritesLocalDataSource();
}

@Riverpod(keepAlive: true)
class Favorites extends _$Favorites {
  @override
  Future<List<PostModel>> build() {
    return ref.watch(favoritesLocalDataSourceProvider).getFavorites();
  }
  Future<void> toggle(PostModel post) async {
    final current = List<PostModel>.from(state.value ?? []);
    final index = current.indexWhere((p) => p.id == post.id);
    if (index >= 0) {
      current.removeAt(index);
    } else {
      current.add(post);
    }
    state = AsyncValue.data(current);
    await ref.read(favoritesLocalDataSourceProvider).saveFavorites(current);
  }

  bool isFavorite(int postId) => state.value?.any((p) => p.id == postId) ?? false;
}
