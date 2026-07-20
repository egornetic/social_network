import 'package:go_router/go_router.dart';
import 'package:social_network_jsonplaceholder/core/widgets/scaffold_with_nav_bar.dart';
import 'package:social_network_jsonplaceholder/features/favorites/presentation/favaurite_screen.dart';
import 'package:social_network_jsonplaceholder/features/home/presentation/home_screen.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';
import 'package:social_network_jsonplaceholder/features/posts/presentation/post_detail_screen.dart';
import 'package:social_network_jsonplaceholder/features/users/domain/models/user_model.dart';
import 'package:social_network_jsonplaceholder/features/users/presentation/screens/user_profile_screen.dart';
import 'package:social_network_jsonplaceholder/features/users/presentation/screens/users_list_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) => ScaffoldWithNavBar(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/users', 
          builder: (context, state) => const UsersListScreen()
        ),
        GoRoute(
          path: '/favorites', 
          builder: (context, state) => const FavauriteScreen()
        ),
      ] 
    ),
    GoRoute(
      path: "/user/:id", 
      builder: (context, state) {
        final user = state.extra as UserModel;
        return UserProfileScreen(user: user);
      },
    ),
    GoRoute(
      path: '/post',
      builder: (context, state) {
        final post = state.extra as PostModel;
        return PostDetailScreen(post: post,);
      },
    ),
  ]
);