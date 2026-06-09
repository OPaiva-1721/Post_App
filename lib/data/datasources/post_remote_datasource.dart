import 'dart:convert';
import '../../core/network/http_client.dart';
import '../models/post_model.dart';

class PostRemoteDatasource {
  final AppHttpClient client;
  PostRemoteDatasource(this.client);

  Future<List<PostModel>> getPosts() async {
    final response = await client.get('/posts');
    final List<dynamic> json = jsonDecode(response.body);
    return json.map((e) => PostModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<PostModel> createPost({required String title, required String body}) async {
    final response = await client.post(
      '/posts',
      body: jsonEncode({'title': title, 'body': body, 'userId': 1}),
    );
    return PostModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }
}
