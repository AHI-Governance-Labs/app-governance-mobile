import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

class ApiClient {
  ApiClient({
    required this.baseUrl,
    http.Client? httpClient,
    this.tokenProvider,
  }) : _httpClient = httpClient ?? http.Client();

  final String baseUrl;
  final http.Client _httpClient;
  final Future<String?> Function({bool forceRefresh})? tokenProvider;

  Future<Object?> getJsonAny(
    String path, {
    bool requiresAuth = false,
  }) async {
    if (baseUrl.trim().isEmpty) {
      throw ApiException('AHI base URL is not configured.');
    }

    final uri = Uri.parse(baseUrl).resolve(path);
    final headers = await _buildHeaders(requiresAuth: requiresAuth);

    http.Response response;
    try {
      response = await _httpClient
          .get(
            uri,
            headers: headers,
          )
          .timeout(const Duration(seconds: 15));
    } on TimeoutException catch (error) {
      throw ApiException('AHI request timed out.', details: error);
    } on http.ClientException catch (error) {
      throw ApiException('AHI network request failed.', details: error);
    }

    if (requiresAuth && response.statusCode == 401) {
      final retryHeaders = await _buildHeaders(
        requiresAuth: true,
        forceRefreshToken: true,
      );
      response = await _httpClient
          .get(uri, headers: retryHeaders)
          .timeout(const Duration(seconds: 15));
    }

    return _decodeResponseValue(response);
  }

  Future<Map<String, dynamic>> getJson(
    String path, {
    bool requiresAuth = false,
  }) async {
    final decoded = await getJsonAny(path, requiresAuth: requiresAuth);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    if (decoded is Map) {
      return decoded.map(
        (key, value) => MapEntry(key.toString(), value),
      );
    }

    throw ApiException('AHI returned a non-object JSON payload.');
  }

  Future<Map<String, dynamic>> postJson(
    String path,
    Map<String, dynamic> body, {
    bool requiresAuth = false,
  }
  ) async {
    if (baseUrl.trim().isEmpty) {
      throw ApiException('AHI base URL is not configured.');
    }

    final uri = Uri.parse(baseUrl).resolve(path);
    final headers = await _buildHeaders(requiresAuth: requiresAuth);

    http.Response response;
    try {
      response = await _httpClient
          .post(
            uri,
            headers: headers,
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));
    } on TimeoutException catch (error) {
      throw ApiException('AHI request timed out.', details: error);
    } on http.ClientException catch (error) {
      throw ApiException('AHI network request failed.', details: error);
    }

    if (requiresAuth && response.statusCode == 401) {
      final retryHeaders = await _buildHeaders(
        requiresAuth: true,
        forceRefreshToken: true,
      );
      response = await _httpClient
          .post(uri, headers: retryHeaders, body: jsonEncode(body))
          .timeout(const Duration(seconds: 15));
    }

    return _decodeResponse(response);
  }

  Future<Map<String, String>> _buildHeaders({
    required bool requiresAuth,
    bool forceRefreshToken = false,
  }) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    if (!requiresAuth) {
      return headers;
    }

    final provider = tokenProvider;
    if (provider == null) {
      throw ApiException('Authenticated request attempted without a token provider.');
    }

    final token = await provider(forceRefresh: forceRefreshToken);
    if (token == null || token.trim().isEmpty) {
      throw ApiException('No active AHI session token is available.');
    }

    headers['Authorization'] = 'Bearer $token';
    return headers;
  }

  String? _extractErrorMessage(Map<String, dynamic>? json) {
    if (json == null) {
      return null;
    }

    final candidates = [json['error'], json['message'], json['detail']];
    for (final candidate in candidates) {
      if (candidate is String && candidate.trim().isNotEmpty) {
        return candidate;
      }
    }
    return null;
  }

  Map<String, dynamic> _decodeResponse(http.Response response) {
    final decoded = _decodeResponseValue(response);
    if (decoded is Map<String, dynamic>) {
      return decoded;
    }
    if (decoded is Map) {
      return decoded.map(
        (key, value) => MapEntry(key.toString(), value),
      );
    }

    throw ApiException('AHI returned a non-object JSON payload.');
  }

  Object? _decodeResponseValue(http.Response response) {
    final responseBody = response.body.trim();
    final decoded = responseBody.isEmpty
        ? <String, dynamic>{}
        : jsonDecode(responseBody);

    final errorBody = decoded is Map
        ? decoded.map((key, value) => MapEntry(key.toString(), value))
        : null;

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        _extractErrorMessage(errorBody) ?? 'AHI returned an unexpected error.',
        statusCode: response.statusCode,
        details: decoded,
      );
    }

    return decoded;
  }
}
