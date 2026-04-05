import 'package:flutter/foundation.dart';

import '../../../../src/core/network/api_exception.dart';
import '../data/models/decision_trace.dart';
import '../data/repositories/audit_repository.dart';

enum AuditStatus { loading, success, error }

class AuditController extends ChangeNotifier {
  AuditController({required AuditRepository repository})
      : _repository = repository;

  final AuditRepository _repository;

  AuditStatus status = AuditStatus.loading;
  List<DecisionTrace> traces = const [];
  String? errorMessage;

  Future<void> load() async {
    status = AuditStatus.loading;
    errorMessage = null;
    notifyListeners();

    try {
      traces = await _repository.getDecisionTrace();
      status = AuditStatus.success;
    } on ApiException catch (error) {
      traces = const [];
      errorMessage = error.message;
      status = AuditStatus.error;
    } catch (_) {
      traces = const [];
      errorMessage = 'Unable to load the private omega trace from AHI.';
      status = AuditStatus.error;
    }

    notifyListeners();
  }
}