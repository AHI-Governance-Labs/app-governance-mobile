class DecisionTrace {
  const DecisionTrace({
    required this.raw,
    this.id,
    this.timestamp,
    this.cycle,
    this.title,
    this.summary,
    this.status,
    this.mode,
    this.source,
    this.actor,
    this.evidenceHash,
  });

  final Map<String, dynamic> raw;
  final String? id;
  final String? timestamp;
  final int? cycle;
  final String? title;
  final String? summary;
  final String? status;
  final String? mode;
  final String? source;
  final String? actor;
  final String? evidenceHash;

  factory DecisionTrace.fromJson(Map<String, dynamic> json) {
    return DecisionTrace(
      raw: json,
      id: _readString(json, const ['id', 'traceId', 'decisionId']),
      timestamp: _readString(
        json,
        const ['timestamp', 'createdAt', 'observedAt', 'updatedAt'],
      ),
      cycle: _readInt(json, const ['currentCycle', 'cycle']),
      title: _readString(
        json,
        const ['decision', 'title', 'event', 'action', 'label'],
      ),
      summary: _readString(
        json,
        const ['summary', 'reason', 'details', 'description', 'message'],
      ),
      status: _readString(
        json,
        const ['status', 'result', 'outcome', 'governanceState'],
      ),
      mode: _readString(json, const ['mode', 'state']),
      source: _readString(json, const ['source', 'origin', 'dataSource']),
      actor: _readString(json, const ['actor', 'agent', 'model']),
      evidenceHash: _readString(
        json,
        const ['evidenceHash', 'evidence', 'hash'],
      ),
    );
  }

  String get displayTitle => title ?? 'Decision trace';

  String? get displaySummary => summary;

  String get displayStatus => status ?? mode ?? 'Observed';

  List<String> get topLevelKeys => raw.keys.take(8).toList();
}

String? _readString(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    final value = json[key];
    if (value is String && value.trim().isNotEmpty) {
      return value.trim();
    }
  }
  return null;
}

int? _readInt(Map<String, dynamic> json, List<String> keys) {
  for (final key in keys) {
    final value = json[key];
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      final parsed = int.tryParse(value);
      if (parsed != null) {
        return parsed;
      }
    }
  }
  return null;
}