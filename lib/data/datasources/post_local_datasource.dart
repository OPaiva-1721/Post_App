import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post_model.dart';

class PostLocalDatasource {
  static const String _postsKey = 'cached_posts';

  final SharedPreferences prefs;
  PostLocalDatasource(this.prefs);

  Future<void> save(List<PostModel> posts) async {
    final encoded = posts.map((p) => jsonEncode(p.toJson())).toList();
    await prefs.setStringList(_postsKey, encoded);
  }

  List<PostModel> getPosts() {
    final saved = prefs.getStringList(_postsKey) ?? [];
    return saved
        .map((s) => PostModel.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  Future<void> clear() async {
    await prefs.remove(_postsKey);
  }
}
