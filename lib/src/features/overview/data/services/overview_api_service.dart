import '../../../../core/network/api_client.dart';

class OverviewApiService {
  OverviewApiService(this._apiClient);

  final ApiClient _apiClient;

  Future<Map<String, dynamic>> fetchOmegaState() {
    return _apiClient.getJson('/api/omega/state');
  }
}