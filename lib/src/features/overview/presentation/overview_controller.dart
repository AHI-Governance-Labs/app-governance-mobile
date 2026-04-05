import 'package:flutter/foundation.dart';

import '../../../core/models/ahi_models.dart';
import '../../../core/network/api_exception.dart';
import '../data/models/omega_state.dart';
import '../data/repositories/overview_repository.dart';

enum OverviewStatus { loading, success, error }

class OverviewController extends ChangeNotifier {
  OverviewController({required OverviewRepository repository})
      : _repository = repository;

  final OverviewRepository _repository;

  OverviewStatus status = OverviewStatus.loading;
  OmegaState? state;
  String? errorMessage;

  Future<void> load() async {
    status = OverviewStatus.loading;
    errorMessage = null;
    notifyListeners();

    try {
      state = await _repository.getOmegaState();
      status = OverviewStatus.success;
    } on ApiException catch (error) {
      errorMessage = error.message;
      status = OverviewStatus.error;
    } catch (_) {
      errorMessage = 'Unable to load the public omega state from AHI.';
      status = OverviewStatus.error;
    }

    notifyListeners();
  }

  List<MetricValue> get liveMetrics {
    final current = state;
    if (current == null) {
      return const [];
    }

    final metrics = <MetricValue>[];

    void addMetric({
      required String name,
      required double? value,
      required String humanLabel,
      required String alertLevel,
      String? unit,
    }) {
      if (value == null) {
        return;
      }

      metrics.add(
        MetricValue(
          name: name,
          value: value,
          status: 'Live',
          humanLabel: humanLabel,
          alertLevel: alertLevel,
          unit: unit,
        ),
      );
    }

    addMetric(
      name: 'Coherence',
      value: current.coherence,
      humanLabel: current.mode ?? 'Mode unknown',
      alertLevel: _coherenceAlert(current.coherence),
    );
    addMetric(
      name: 'Entropy',
      value: current.entropy,
      humanLabel: 'Public omega signal',
      alertLevel: 'Live',
    );
    addMetric(
      name: 'Respiration',
      value: current.respiration,
      humanLabel: current.mode ?? 'Live',
      alertLevel: 'Live',
    );
    addMetric(
      name: 'Surprise',
      value: current.surprise,
      humanLabel: current.ethicalAlignment ?? 'Observed',
      alertLevel: 'Live',
    );

    return metrics;
  }

  String _coherenceAlert(double? coherence) {
    if (coherence == null) {
      return 'Live';
    }
    if (coherence >= 0.7) {
      return 'Safe';
    }
    if (coherence >= 0.4) {
      return 'Warning';
    }
    return 'Critical';
  }
}