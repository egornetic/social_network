import 'package:flutter_riverpod/flutter_riverpod.dart';

class PostsSearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';
}

final postsSearchQueryProvider =
    NotifierProvider<PostsSearchQueryNotifier, String>(PostsSearchQueryNotifier.new);
