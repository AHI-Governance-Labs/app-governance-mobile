import '../../network/api_exception.dart';
import '../../network/api_client.dart';

class AuthSmokeTestResult {
  const AuthSmokeTestResult({
    required this.path,
    required this.tokenPreview,
    required this.payloadShape,
    required this.topLevelKeys,
    this.itemCount,
  });

  final String path;
  final String tokenPreview;
  final String payloadShape;
  final List<String> topLevelKeys;
  final int? itemCount;
}

class AuthSmokeTestService {
  const AuthSmokeTestService({
    required ApiClient apiClient,
    required this.tokenProvider,
  }) : _apiClient = apiClient;

  final ApiClient _apiClient;
  final Future<String?> Function({bool forceRefresh}) tokenProvider;

  Future<AuthSmokeTestResult> run({required String path}) async {
    final token = await tokenProvider(forceRefresh: true);
    if (token == null || token.trim().isEmpty) {
      throw ApiException('No active AHI session token is available.');
    }

    final response = await _apiClient.getJsonAny(path, requiresAuth: true);

    return AuthSmokeTestResult(
      path: path,
      tokenPreview: _redactToken(token),
      payloadShape: _payloadShape(response),
      topLevelKeys: _topLevelKeys(response),
      itemCount: response is List ? response.length : null,
    );
  }

  List<String> _topLevelKeys(Object? response) {
    if (response is! Map) {
      return const <String>[];
    }

    return response.keys.map((key) => key.toString()).take(8).toList();
  }

  String _payloadShape(Object? response) {
    if (response is Map) {
      return 'object';
    }
    if (response is List) {
      return 'array';
    }
    return response.runtimeType.toString();
  }

  String _redactToken(String token) {
    if (token.length <= 18) {
      return token;
    }

    return '${token.substring(0, 12)}...${token.substring(token.length - 6)}';
  }
}