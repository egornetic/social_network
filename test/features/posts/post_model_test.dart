

import 'package:flutter_test/flutter_test.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

void main(){
  group("PostModel", (){
    test("fromJson корректно парсит пост", (){
      final json = {
        'userId': 1,
        'id': 1,
        'title': 'test title',
        'body': 'test body',
      };
    

      final post = PostModel.fromJson(json);
      expect(post.userId, 1);
      expect(post.id, 1);
      expect(post.title, 'test title');
      expect(post.body, 'test body');
    });

    test("toJson", (){
      final post = PostModel(userId: 2, body: "body", id: 3, title: "title");
      expect(post.toJson(), {    
        'userId': 2,
        'id': 3,
        'title': 'title',
        'body': 'body',
      });
    });
  });
}