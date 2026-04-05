import 'package:flutter/material.dart';

import '../../../core/models/ahi_models.dart';
import '../../../core/repositories/ahi_read_repository.dart';
import '../widgets/audit_result_card.dart';

class RunAuditScreen extends StatefulWidget {
  const RunAuditScreen({super.key, required this.repository});

  final AhiReadRepository repository;

  @override
  State<RunAuditScreen> createState() => _RunAuditScreenState();
}

class _RunAuditScreenState extends State<RunAuditScreen> {
  String _system = 'Sovereign-Alpha';
  String _agent = 'Credit Integrity Evaluator';
  String _policy = 'Credit Risk Integrity';
  String _priority = 'High';

  late final Future<List<Object>> _mockDataFuture = Future.wait<Object>([
    widget.repository.getSystems(),
    widget.repository.getAgents(),
    widget.repository.getLatestRunResult(),
  ]);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Run Audit')),
      body: FutureBuilder<List<Object>>(
        future: _mockDataFuture,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final systems = snapshot.data![0] as List<SystemSnapshot>;
          final agents = snapshot.data![1] as List<AgentSnapshot>;
          final latestRun = snapshot.data![2] as AuditExecutionResult;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Text('Launch the Syntergic engine', style: textTheme.displaySmall),
              const SizedBox(height: 10),
              Text(
                'Use the runner to recompute trajectory analysis, entropy scans, Ricci stability, and consensus distance under policy pressure.',
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              _PickerField(
                label: 'System',
                value: _system,
                values: systems.map((system) => system.name).toList(),
                onChanged: (value) => setState(() => _system = value),
              ),
              const SizedBox(height: 14),
              _PickerField(
                label: 'Agent',
                value: _agent,
                values: agents.map((agent) => agent.name).toList(),
                onChanged: (value) => setState(() => _agent = value),
              ),
              const SizedBox(height: 14),
              _PickerField(
                label: 'Policy',
                value: _policy,
                values: const ['Credit Risk Integrity', 'Medical Safety Lane', 'Logistics Stability'],
                onChanged: (value) => setState(() => _policy = value),
              ),
              const SizedBox(height: 14),
              _PickerField(
                label: 'Priority',
                value: _priority,
                values: const ['High', 'Critical', 'Routine'],
                onChanged: (value) => setState(() => _priority = value),
              ),
              const SizedBox(height: 20),
              ElevatedButton(onPressed: () => setState(() {}), child: const Text('Run Governance Audit')),
              const SizedBox(height: 18),
              AuditResultCard(result: latestRun),
            ],
          );
        },
      ),
    );
  }
}

class _PickerField extends StatelessWidget {
  const _PickerField({
    required this.label,
    required this.value,
    required this.values,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> values;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: DropdownButtonFormField<String>(
          initialValue: value,
          decoration: InputDecoration(labelText: label, border: InputBorder.none),
          items: values.map((item) => DropdownMenuItem<String>(value: item, child: Text(item))).toList(),
          onChanged: (selected) {
            if (selected != null) {
              onChanged(selected);
            }
          },
        ),
      ),
    );
  }
}