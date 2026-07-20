import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/theme/colors/colors.dart';
import 'package:social_network_jsonplaceholder/core/theme/text_style/text_style.dart';
import 'package:social_network_jsonplaceholder/core/widgets/is_favorite_icon.dart';
import 'package:social_network_jsonplaceholder/core/widgets/post_card.dart';
import 'package:social_network_jsonplaceholder/features/favorites/presentation/providers/favorites_provider.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';
import 'package:social_network_jsonplaceholder/features/posts/presentation/providers/post_provider.dart';
import 'package:social_network_jsonplaceholder/features/posts/presentation/widgets/comment_card.dart';

class PostDetailScreen extends ConsumerWidget {
  final PostModel post;

  const PostDetailScreen({super.key, required this.post});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncComments = ref.watch(commentsProvider(post.id));

    return Scaffold(
      body: Column( 
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                height: 240,
                width: double.infinity,
                color: AppColors.whiteBackground,
              ),
              Positioned(
                top: 24,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black26,
                  child: IconButton(
                    onPressed: () => context.pop(), 
                    icon: Icon(Icons.arrow_back, color: Colors.white,),
                    
                  ),
                )
              ),
              Positioned(
                top: 24,
                right: 16,
                child:  IsFavoriteIcon(post: post,)

              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              post.title,
              style: AppTextStyles.title,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
            child: Text(
              post.body,
              style: AppTextStyles.body,
            ),
          ),


          Divider(height: 1,),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.refresh(commentsProvider(post.id).future),
              child: asyncComments.when(
                data: (comments){
                  if (comments.isEmpty){
                    return Center(child: Text("нет комментариев"));
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text("Комментарии (${comments.length}):"),
                      ),
                      // SizedBox(height: 8,),
                      Expanded(
                        child: ListView.builder(
                          itemCount: comments.length,
                          itemBuilder: (context, index){
                            final comment = comments[index];
                            return CommentCard(comment: comment,);
                          }
                        ),
                      ),
                    ],
                  );
                },  
              
                loading: () => CircularProgressIndicator(),
                error: (error, StateError) => Center(
                  child: ElevatedButton(
                    onPressed: () => ref.invalidate(commentsProvider(post.id)), 
                    child: Text("Повторить")
                  ),
                ),
              ),
            ),
          ),

        ],
      ),
    );
  }
}