import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:social_network_jsonplaceholder/features/posts/domain/models/post_model/post_model.dart';

class FavoritesLocalDataSource {
  static const _key = 'favorite_post';

  Future<List<PostModel>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List;
    return decoded.map((e) => PostModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<void> saveFavorites(List<PostModel> posts) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(posts.map((p) => p.toJson()).toList());
    await prefs.setString(_key, encoded);
  }

}
