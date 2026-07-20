import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:social_network_jsonplaceholder/features/home/presentation/home_screen.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';
import 'package:social_network_jsonplaceholder/features/posts/presentation/providers/post_provider.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('HomeScreen показывает список постов после загрузки', (tester) async {
    final posts = [
      PostModel(userId: 1, id: 1, title: 'Первый пост', body: 'Текст первого поста'),
      PostModel(userId: 1, id: 2, title: 'Второй пост', body: 'Текст второго поста'),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          postsProvider.overrideWith((ref) async => posts),
        ],
        child: const MaterialApp(home: HomeScreen()),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pumpAndSettle();

    expect(find.text('Первый пост'), findsOneWidget);
    expect(find.text('Второй пост'), findsOneWidget);
  });
}
