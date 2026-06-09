import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/http_client.dart';
import 'data/datasources/post_local_datasource.dart';
import 'data/datasources/post_remote_datasource.dart';
import 'data/repositories/post_repository_impl.dart';
import 'presentation/pages/post_list_page.dart';
import 'presentation/viewmodels/post_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final client = AppHttpClient();
  final remoteDatasource = PostRemoteDatasource(client);
  final localDatasource = PostLocalDatasource(prefs);
  final repository = PostRepositoryImpl(remoteDatasource, localDatasource);
  final viewModel = PostViewModel(repository);

  runApp(MyApp(viewModel: viewModel));
}

class MyApp extends StatelessWidget {
  final PostViewModel viewModel;
  const MyApp({super.key, required this.viewModel});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Posts App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: PostListPage(viewModel: viewModel),
      debugShowCheckedModeBanner: false,
    );
  }
}
