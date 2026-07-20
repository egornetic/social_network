import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/theme/colors/colors.dart';
import 'package:social_network_jsonplaceholder/core/theme/text_style/text_style.dart';
import 'package:social_network_jsonplaceholder/features/users/domain/models/user_model.dart';

class UserListItem extends StatelessWidget {
  final UserModel user;
  const UserListItem({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
      child: GestureDetector(
        onTap: () => context.push(
          "/user/${user.id}",
          extra: user,
        ),
        child: Container(
          height: 80,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(24)),
            color: AppColors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                CircleAvatar(
                  child: Text(user.name[0]), 
                  radius: 24,
                  backgroundColor: AppColors.whiteBackground,
                  foregroundColor: Colors.black,
                ),
                SizedBox(width: 16,),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        user.name,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.title,
                        maxLines: 1,
                      ),
                      Text(
                        user.email,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.body,
                        maxLines: 2,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        )
      ),
    );
  }
}