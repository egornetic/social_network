import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/features/posts/presentation/providers/post_provider.dart';
import 'package:social_network_jsonplaceholder/features/users/domain/models/user_model.dart';

class UserProfileScreen extends ConsumerWidget {
  final UserModel user;

  const UserProfileScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncPosts = ref.watch(postsByUserIdProvider(user.id));

    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(user.email),
                Text(user.phone),
                Text(user.website),
                const SizedBox(height: 4),
                Text(user.company.name, style: const TextStyle(fontStyle: FontStyle.italic)),
              ],
            ),
          ),
          const Divider(height: 1),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text('Публикации', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          Expanded(
            child: asyncPosts.when(
              data: (posts) {
                if (posts.isEmpty) {
                  return const Center(child: Text('Публикаций пока нет'));
                }
                return ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final post = posts[index];
                    return ListTile(
                      title: Text(post.title),
                      subtitle: Text(post.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                      onTap: () => context.push('/post', extra: post),
                    );
                  },
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, stackTrace) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Не удалось загрузить публикации'),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      onPressed: () => ref.invalidate(postsByUserIdProvider(user.id)),
                      child: const Text('Повторить'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
