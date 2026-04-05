import '../models/ahi_models.dart';
import '../mock/ahi_mock_data.dart';

abstract class AhiReadRepository {
  Future<List<SystemSnapshot>> getSystems();

  Future<List<AgentSnapshot>> getAgents();

  Future<List<AuditEvent>> getAuditEvents();

  Future<AuditExecutionResult> getLatestRunResult();
}

class MockAhiReadRepository implements AhiReadRepository {
  const MockAhiReadRepository();

  @override
  Future<List<AgentSnapshot>> getAgents() async => AhiMockData.agents;

  @override
  Future<List<AuditEvent>> getAuditEvents() async => AhiMockData.auditEvents;

  @override
  Future<AuditExecutionResult> getLatestRunResult() async => AhiMockData.latestRun;

  @override
  Future<List<SystemSnapshot>> getSystems() async => AhiMockData.systems;
}