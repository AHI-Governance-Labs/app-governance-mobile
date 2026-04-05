class MetricValue {
  const MetricValue({
    required this.name,
    required this.value,
    required this.status,
    required this.humanLabel,
    required this.alertLevel,
    this.unit,
  });

  final String name;
  final double value;
  final String status;
  final String humanLabel;
  final String alertLevel;
  final String? unit;
}

class SystemSnapshot {
  const SystemSnapshot({
    required this.id,
    required this.name,
    required this.context,
    required this.complianceLevel,
    required this.metrics,
    required this.activeAgents,
    required this.unstableNodes,
    required this.cycleDetected,
  });

  final String id;
  final String name;
  final String context;
  final String complianceLevel;
  final Map<String, MetricValue> metrics;
  final int activeAgents;
  final int unstableNodes;
  final bool cycleDetected;
}

class AgentSnapshot {
  const AgentSnapshot({
    required this.name,
    required this.model,
    required this.status,
    required this.load,
    required this.systemId,
  });

  final String name;
  final String model;
  final String status;
  final int load;
  final String systemId;
}

class AuditEvent {
  const AuditEvent({
    required this.timestamp,
    required this.title,
    required this.model,
    required this.policy,
    required this.result,
    required this.evidenceHash,
  });

  final String timestamp;
  final String title;
  final String model;
  final String policy;
  final String result;
  final String evidenceHash;
}

class AuditExecutionResult {
  const AuditExecutionResult({
    required this.integrityScore,
    required this.alignmentDrift,
    required this.risk,
    required this.recommendation,
  });

  final double integrityScore;
  final String alignmentDrift;
  final String risk;
  final String recommendation;
}