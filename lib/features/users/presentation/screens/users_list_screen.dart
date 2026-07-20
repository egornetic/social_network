import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/theme/colors/colors.dart';
import 'package:social_network_jsonplaceholder/core/theme/text_style/text_style.dart';
import 'package:social_network_jsonplaceholder/features/users/presentation/providers/user_provider.dart';
import 'package:social_network_jsonplaceholder/features/users/presentation/widgets/user_list_item.dart';

class UsersListScreen extends ConsumerWidget {
  const UsersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncUsers = ref.watch(usersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Пользователи')),
      body: asyncUsers.when(
        data: (users) {
          if (users.isEmpty) {
            return const Center(child: Text('Пользователей пока нет'));
          }
          
          return RefreshIndicator(
            onRefresh: () => ref.refresh(usersProvider.future),
            child: ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index){
                final user = users[index];
                return UserListItem(user: user);
              }
            ),
          );
          
        },       
        error: (error, StackTrace) => Center(
          child: Column(
            children: [
              Text(error.toString()),
              SizedBox(height: 8,),
              ElevatedButton(
                onPressed: () => ref.invalidate(usersProvider),
                child: const Text('Повторить'),
              ),
            ],
          ),
        ), 
        loading: () => Center(child: CircularProgressIndicator()),
      ),
    );
  }
}