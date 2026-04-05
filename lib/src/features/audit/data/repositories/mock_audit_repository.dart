import '../../../../core/mock/ahi_mock_data.dart';
import '../models/decision_trace.dart';
import 'audit_repository.dart';

class MockAuditRepository implements AuditRepository {
  const MockAuditRepository();

  @override
  Future<List<DecisionTrace>> getDecisionTrace() async {
    return AhiMockData.auditEvents
        .map(
          (event) => DecisionTrace(
            raw: <String, dynamic>{
              'timestamp': event.timestamp,
              'title': event.title,
              'model': event.model,
              'policy': event.policy,
              'result': event.result,
              'evidenceHash': event.evidenceHash,
            },
            timestamp: event.timestamp,
            title: event.title,
            status: event.result,
            actor: event.model,
            source: event.policy,
            evidenceHash: event.evidenceHash,
          ),
        )
        .toList();
  }
}