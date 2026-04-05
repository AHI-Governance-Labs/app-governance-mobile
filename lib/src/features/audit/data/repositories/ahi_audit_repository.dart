import '../../../../core/network/api_exception.dart';
import '../models/decision_trace.dart';
import '../services/audit_api_service.dart';
import 'audit_repository.dart';

class AhiAuditRepository implements AuditRepository {
  AhiAuditRepository({required AuditApiService apiService})
      : _apiService = apiService;

  final AuditApiService _apiService;

  @override
  Future<List<DecisionTrace>> getDecisionTrace() async {
    final payload = await _apiService.fetchDecisionTrace();
    final items = _extractItems(payload);
    return items
        .whereType<Map>()
        .map(
          (item) => DecisionTrace.fromJson(
            item.map((key, value) => MapEntry(key.toString(), value)),
          ),
        )
        .toList();
  }

  List<dynamic> _extractItems(Object? payload) {
    if (payload is List<dynamic>) {
      return payload;
    }

    if (payload is Map<String, dynamic>) {
      final traces = payload['traces'];
      final items = payload['items'];
      if (traces is List<dynamic>) {
        return traces;
      }
      if (items is List<dynamic>) {
        return items;
      }
    }

    throw ApiException('AHI trace returned an unexpected payload.');
  }
}