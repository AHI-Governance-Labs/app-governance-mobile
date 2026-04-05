import 'package:flutter/material.dart';

import '../../../core/models/ahi_models.dart';
import '../../../core/theme/app_theme.dart';

class AgentTile extends StatelessWidget {
  const AgentTile({super.key, required this.agent});

  final AgentSnapshot agent;

  Color _statusColor() {
    switch (agent.status) {
      case 'Active':
        return AppTheme.signal;
      case 'Warning':
        return AppTheme.amber;
      case 'Critical':
        return AppTheme.danger;
      default:
        return AppTheme.steel;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final statusColor = _statusColor();

    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        title: Text(agent.name, style: textTheme.titleMedium),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text('${agent.model} • ${agent.status} • Load ${agent.load}%', style: textTheme.bodyMedium),
        ),
        trailing: Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
        ),
      ),
    );
  }
}