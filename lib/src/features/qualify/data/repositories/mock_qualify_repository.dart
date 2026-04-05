import '../models/qualify_request.dart';
import '../models/qualify_response.dart';
import 'qualify_repository.dart';

class MockQualifyRepository implements QualifyRepository {
  const MockQualifyRepository();

  @override
  Future<QualifyResponse> submitIntake(QualifyRequest request) async {
    return const QualifyResponse(
      ok: true,
      id: 'mock-intake-id',
      notificationDelivered: true,
    );
  }
}