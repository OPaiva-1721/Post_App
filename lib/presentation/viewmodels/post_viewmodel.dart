import 'package:flutter/foundation.dart';
import '../../domain/repositories/post_repository.dart';
import 'post_state.dart';

class PostViewModel {
  final PostRepository repository;
  final ValueNotifier<PostState> state = ValueNotifier(const PostState());

  PostViewModel(this.repository);

  Future<void> loadPosts() async {
    state.value = state.value.copyWith(isLoading: true, error: null);
    try {
      final posts = await repository.getPosts();
      state.value = state.value.copyWith(isLoading: false, posts: posts);
    } catch (e) {
      state.value = state.value.copyWith(isLoading: false, error: e.toString());
    }
  }

  Future<void> createPost({required String title, required String body}) async {
    state.value = state.value.copyWith(isLoading: true, error: null);
    try {
      final newPost = await repository.createPost(title: title, body: body);
      final updated = [newPost, ...state.value.posts];
      state.value = state.value.copyWith(isLoading: false, posts: updated);
    } catch (e) {
      state.value = state.value.copyWith(isLoading: false, error: e.toString());
    }
  }

  void dispose() => state.dispose();
}
