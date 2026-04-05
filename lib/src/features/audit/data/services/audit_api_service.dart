import '../../../../core/network/api_client.dart';

class AuditApiService {
  AuditApiService(this._apiClient);

  final ApiClient _apiClient;

  Future<Object?> fetchDecisionTrace() {
    return _apiClient.getJsonAny(
      '/api/omega/trace',
      requiresAuth: true,
    );
  }
}