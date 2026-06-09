import 'package:http/http.dart' as http;
import '../errors/failure.dart';

class AppHttpClient {
  final http.Client _client;
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  AppHttpClient({http.Client? client}) : _client = client ?? http.Client();

  Future<http.Response> get(String path) async {
    final response = await _client.get(Uri.parse('$_baseUrl$path'));
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Failure('GET $path falhou com status ${response.statusCode}');
    }
    return response;
  }

  Future<http.Response> post(String path, {required String body}) async {
    final response = await _client.post(
      Uri.parse('$_baseUrl$path'),
      headers: {'Content-Type': 'application/json'},
      body: body,
    );
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Failure('POST $path falhou com status ${response.statusCode}');
    }
    return response;
  }

  void dispose() => _client.close();
}
