import '../../../../core/network/api_client.dart';
import '../models/qualify_request.dart';

class QualifyApiService {
  QualifyApiService(this._apiClient);

  final ApiClient _apiClient;

  Future<Map<String, dynamic>> submitQualify(QualifyRequest request) {
    return _apiClient.postJson('/api/qualify', request.toJson());
  }
}