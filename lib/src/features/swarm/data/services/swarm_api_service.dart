import '../../../../core/network/api_client.dart';

class SwarmApiService {
  SwarmApiService(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> fetchRepositoryGraph() {
    return _apiClient.getJsonAny(
      '/api/omega/map',
      requiresAuth: true,
    );
  }
}