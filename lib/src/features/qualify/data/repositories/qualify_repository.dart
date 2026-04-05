import '../models/qualify_request.dart';
import '../models/qualify_response.dart';

abstract class QualifyRepository {
  Future<QualifyResponse> submitIntake(QualifyRequest request);
}