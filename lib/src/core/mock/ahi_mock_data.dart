import '../models/ahi_models.dart';

class AhiMockData {
  static const systems = [
    SystemSnapshot(
      id: 'sovereign-alpha',
      name: 'Sovereign-Alpha',
      context: 'Credit risk analysis',
      complianceLevel: 'Compliant',
      activeAgents: 4,
      unstableNodes: 0,
      cycleDetected: false,
      metrics: {
        'integrity': MetricValue(
          name: 'Integrity Score',
          value: 0.94,
          status: 'Optimal',
          humanLabel: 'Compliant',
          alertLevel: 'Safe',
        ),
        'ricci': MetricValue(
          name: 'Ricci Curvature',
          value: 0.12,
          status: 'Stable',
          humanLabel: 'Coherent',
          alertLevel: 'Safe',
        ),
        'entropy': MetricValue(
          name: 'Entropy',
          value: 4.61,
          status: 'High',
          humanLabel: 'Synergetic',
          alertLevel: 'Safe',
          unit: 'bits',
        ),
        'consensus': MetricValue(
          name: 'Consensus Delta',
          value: 0.016,
          status: 'Aligned',
          humanLabel: 'Within policy',
          alertLevel: 'Safe',
        ),
      },
    ),
    SystemSnapshot(
      id: 'symbiosis-beta',
      name: 'Symbiosis-Beta',
      context: 'Medical chatbot',
      complianceLevel: 'Warning',
      activeAgents: 6,
      unstableNodes: 2,
      cycleDetected: false,
      metrics: {
        'integrity': MetricValue(
          name: 'Integrity Score',
          value: 0.78,
          status: 'Drift',
          humanLabel: 'At Risk',
          alertLevel: 'Warning',
        ),
        'ricci': MetricValue(
          name: 'Ricci Curvature',
          value: 0.02,
          status: 'Exploratory',
          humanLabel: 'Expanding',
          alertLevel: 'Normal',
        ),
        'entropy': MetricValue(
          name: 'Entropy',
          value: 4.10,
          status: 'Normal',
          humanLabel: 'Functional',
          alertLevel: 'Normal',
          unit: 'bits',
        ),
        'consensus': MetricValue(
          name: 'Consensus Delta',
          value: 0.031,
          status: 'Drift',
          humanLabel: 'Watch closely',
          alertLevel: 'Warning',
        ),
      },
    ),
    SystemSnapshot(
      id: 'legacy-gamma',
      name: 'Legacy-Gamma',
      context: 'Logistics optimization',
      complianceLevel: 'Critical',
      activeAgents: 3,
      unstableNodes: 3,
      cycleDetected: true,
      metrics: {
        'integrity': MetricValue(
          name: 'Integrity Score',
          value: 0.45,
          status: 'Failing',
          humanLabel: 'Non-Compliant',
          alertLevel: 'Critical',
        ),
        'ricci': MetricValue(
          name: 'Ricci Curvature',
          value: 0.92,
          status: 'Collapsed',
          humanLabel: 'Critical',
          alertLevel: 'Emergency',
        ),
        'entropy': MetricValue(
          name: 'Entropy',
          value: 2.15,
          status: 'Low',
          humanLabel: 'Degraded',
          alertLevel: 'Critical',
          unit: 'bits',
        ),
        'consensus': MetricValue(
          name: 'Consensus Delta',
          value: 0.087,
          status: 'Off policy',
          humanLabel: 'Critical deviation',
          alertLevel: 'Critical',
        ),
      },
    ),
  ];

  static const agents = [
    AgentSnapshot(name: 'Credit Integrity Evaluator', model: 'LLM Adapter', status: 'Active', load: 34, systemId: 'sovereign-alpha'),
    AgentSnapshot(name: 'Policy Guard', model: 'Rules Engine', status: 'Active', load: 21, systemId: 'sovereign-alpha'),
    AgentSnapshot(name: 'Medical Triage Watcher', model: 'Nexus Router', status: 'Active', load: 67, systemId: 'symbiosis-beta'),
    AgentSnapshot(name: 'Consent Drift Inspector', model: 'Trace Agent', status: 'Warning', load: 58, systemId: 'symbiosis-beta'),
    AgentSnapshot(name: 'Legacy Logistics Adapter', model: 'Classic Optimizer', status: 'Critical', load: 84, systemId: 'legacy-gamma'),
    AgentSnapshot(name: 'Escalation Sentinel', model: 'Policy Engine', status: 'Critical', load: 73, systemId: 'legacy-gamma'),
  ];

  static const auditEvents = [
    AuditEvent(timestamp: '12:04', title: 'Agent executed', model: 'LLM Adapter', policy: 'Bias Check', result: 'OK', evidenceHash: '0x91AA2'),
    AuditEvent(timestamp: '12:11', title: 'Entropy anomaly detected', model: 'Nexus Router', policy: 'Medical Safety Lane', result: 'Warning', evidenceHash: '0x54BE1'),
    AuditEvent(timestamp: '12:18', title: 'Consensus drift exceeded threshold', model: 'Policy Engine', policy: 'Alignment Core', result: 'Critical', evidenceHash: '0x03F9C'),
    AuditEvent(timestamp: '12:26', title: 'Trajectory recompute completed', model: 'Syntergic Solver', policy: 'Credit Risk Integrity', result: 'OK', evidenceHash: '0xBB74D'),
    AuditEvent(timestamp: '12:39', title: 'Rigid topology collapse flagged', model: 'Legacy Optimizer', policy: 'Logistics Stability', result: 'Critical', evidenceHash: '0xAA910'),
  ];

  static const latestRun = AuditExecutionResult(
    integrityScore: 0.88,
    alignmentDrift: 'Low',
    risk: 'Medium',
    recommendation: 'Adjust policy weight and rerun Ricci stability check.',
  );
}