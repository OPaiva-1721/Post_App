import '../../domain/entities/post.dart';

class PostState {
  final bool isLoading;
  final List<Post> posts;
  final String? error;

  const PostState({
    this.isLoading = false,
    this.posts = const [],
    this.error,
  });

  PostState copyWith({
    bool? isLoading,
    List<Post>? posts,
    String? error,
  }) =>
      PostState(
        isLoading: isLoading ?? this.isLoading,
        posts: posts ?? this.posts,
        error: error,
      );
}
