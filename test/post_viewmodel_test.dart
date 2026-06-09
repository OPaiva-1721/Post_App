import 'package:flutter_test/flutter_test.dart';
import 'package:posts_app/domain/entities/post.dart';
import 'package:posts_app/domain/repositories/post_repository.dart';
import 'package:posts_app/presentation/viewmodels/post_state.dart';
import 'package:posts_app/presentation/viewmodels/post_viewmodel.dart';

class FakePostRepository implements PostRepository {
  final List<Post> fakePosts;
  final Exception? error;

  FakePostRepository({this.fakePosts = const [], this.error});

  @override
  Future<List<Post>> getPosts() async {
    if (error != null) throw error!;
    return fakePosts;
  }

  @override
  Future<Post> createPost({required String title, required String body}) async {
    if (error != null) throw error!;
    return Post(id: 101, userId: 1, title: title, body: body);
  }
}

void main() {
  group('PostViewModel', () {
    test('loadPosts sets isLoading then populates posts', () async {
      final posts = [
        const Post(id: 1, userId: 1, title: 'Title', body: 'Body'),
      ];
      final vm = PostViewModel(FakePostRepository(fakePosts: posts));

      await vm.loadPosts();

      expect(vm.state.value.isLoading, false);
      expect(vm.state.value.posts, posts);
      expect(vm.state.value.error, null);
    });

    test('loadPosts sets error on failure', () async {
      final vm = PostViewModel(
        FakePostRepository(error: Exception('network error')),
      );

      await vm.loadPosts();

      expect(vm.state.value.isLoading, false);
      expect(vm.state.value.posts, isEmpty);
      expect(vm.state.value.error, isNotNull);
    });

    test('createPost prepends new post to list', () async {
      const existing = Post(id: 1, userId: 1, title: 'Old', body: 'Body');
      final vm = PostViewModel(FakePostRepository(fakePosts: [existing]));
      await vm.loadPosts();

      await vm.createPost(title: 'New', body: 'New body');

      expect(vm.state.value.posts.first.title, 'New');
      expect(vm.state.value.posts.length, 2);
    });
  });
}
