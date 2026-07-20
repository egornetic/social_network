import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/widgets/post_card.dart';
import 'package:social_network_jsonplaceholder/features/favorites/presentation/providers/favorites_provider.dart';

class FavauriteScreen extends ConsumerWidget {
  const FavauriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncFavorites = ref.watch(favoritesProvider);
    return Center(
      child: asyncFavorites.when(
      data: (posts) {
        if (posts.isEmpty) return const Center(child: Text('Пока нет избранных публикаций'));
          return ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) {
              final post = posts[index];
              return PostCard(post: post);
            },
          );
        },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, st) => const Center(child: Text('Не удалось загрузить избранное')),
    ),
    );
  }
}