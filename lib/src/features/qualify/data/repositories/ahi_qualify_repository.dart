import '../models/qualify_request.dart';
import '../models/qualify_response.dart';
import '../services/qualify_api_service.dart';
import 'qualify_repository.dart';

class AhiQualifyRepository implements QualifyRepository {
  AhiQualifyRepository({required QualifyApiService apiService})
      : _apiService = apiService;

  final QualifyApiService _apiService;

  @override
  Future<QualifyResponse> submitIntake(QualifyRequest request) async {
    final response = await _apiService.submitQualify(request);
    return QualifyResponse.fromJson(response, fallbackRequest: request);
  }
}