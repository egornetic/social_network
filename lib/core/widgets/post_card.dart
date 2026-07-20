import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/theme/colors/colors.dart';
import 'package:social_network_jsonplaceholder/core/theme/text_style/text_style.dart';
import 'package:social_network_jsonplaceholder/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

class PostCard extends ConsumerWidget {
  final PostModel post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return GestureDetector(           
      onTap: () => context.push("/post", extra: post),
      child: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
        child: Container(
          height: 128,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(24)),
            color: AppColors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  child: Text(post.title.substring(0, post.title.length < 3 ? post.title.length : 3)), 
                  radius: 40,
                  backgroundColor: AppColors.whiteBackground,
                  foregroundColor: Colors.black,
                ),

                SizedBox(width: 16,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post.title,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.title,
                        maxLines: 1,
                      ),
                      SizedBox(height: 4,),
                      Text(
                        post.body,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.body,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(
                    ref.watch(favoritesProvider).value?.any((p) => p.id == post.id) ?? false
                        ? Icons.favorite
                        : Icons.favorite_border,
                  ),
                  onPressed: () => ref.read(favoritesProvider.notifier).toggle(post),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}