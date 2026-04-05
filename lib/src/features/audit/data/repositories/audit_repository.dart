import '../models/decision_trace.dart';

abstract class AuditRepository {
  Future<List<DecisionTrace>> getDecisionTrace();
}