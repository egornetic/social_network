import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_network_jsonplaceholder/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

class IsFavoriteIcon extends ConsumerWidget {
  final PostModel post;
  const IsFavoriteIcon({super.key, required this.post});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return  CircleAvatar(
      backgroundColor: Colors.black26,
      child: IconButton(
        icon: Icon(
          ref.watch(favoritesProvider).value?.any((p) => p.id == post.id) ?? false
              ? Icons.favorite 
              : Icons.favorite_border, 
          color: Colors.red
        ),
        onPressed: () => ref.read(favoritesProvider.notifier).toggle(post),
      ),
    );
  }
}