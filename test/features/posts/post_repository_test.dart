

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:social_network_jsonplaceholder/features/posts/data/repository/post_repository.dart';

class MockDio extends Mock implements Dio{}


void main() {
  late MockDio mockDio;
  late PostRepository repository;

  setUp((){
    mockDio = MockDio();
    repository = PostRepository(dio: mockDio);
  });

  test("get post возвращает список postModel", () async {
    final data = [
      {'userId': 1, 'id': 1, 'title': 'title 1', 'body': 'body 1'},
      {'userId': 1, 'id': 2, 'title': 'title 2', 'body': 'body 2'},
    ];

    when(() => mockDio.get('/posts')).thenAnswer(
      (_) async => Response(
        data: data,
        requestOptions: RequestOptions(path: "/posts"),
        statusCode: 200,
      )
    );

    final posts = await repository.getPosts();


    expect(posts.length, 2);
    expect(posts.first.title, "title 1");
  });




}