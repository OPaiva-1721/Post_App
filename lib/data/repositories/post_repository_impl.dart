import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_local_datasource.dart';
import '../datasources/post_remote_datasource.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDatasource remoteDatasource;
  final PostLocalDatasource localDatasource;

  PostRepositoryImpl(this.remoteDatasource, this.localDatasource);

  @override
  Future<List<Post>> getPosts() async {
    try {
      final remote = await remoteDatasource.getPosts();
      await localDatasource.save(remote);
      return remote.map((m) => m.toEntity()).toList();
    } catch (_) {
      final local = localDatasource.getPosts();
      if (local.isNotEmpty) return local.map((m) => m.toEntity()).toList();
      rethrow;
    }
  }

  @override
  Future<Post> createPost({required String title, required String body}) async {
    final model = await remoteDatasource.createPost(title: title, body: body);
    return model.toEntity();
  }
}
