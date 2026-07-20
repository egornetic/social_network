import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/theme/colors/colors.dart';
import 'package:social_network_jsonplaceholder/core/theme/text_style/text_style.dart';
import 'package:social_network_jsonplaceholder/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/comment_model/comment_model.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

class CommentCard extends ConsumerWidget {
  final CommentModel comment;

  const CommentCard({super.key, required this.comment});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
        child: Container(
          // height: 82,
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
                  radius: 30,
                  backgroundColor: AppColors.whiteBackground,
                  foregroundColor: Colors.black,
                  child: Text(comment.email.substring(0, comment.email.length < 3 ? comment.email.length : 3)),
                ),
                // Container(
                //   height: 80,
                //   width: 80,
                //   decoration: BoxDecoration(
                //     color: AppColors.whiteBackground,
                //     borderRadius: BorderRadius.all(Radius.circular(80))
                //   ),
                // ),
                SizedBox(width: 16,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        comment.email,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.title,
                        maxLines: 1,
                      ),
                      SizedBox(height: 4,),
                      Text(
                        comment.body,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.body,
                        maxLines: 5,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
    );
  }
}