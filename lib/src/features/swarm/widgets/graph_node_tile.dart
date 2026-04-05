import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../data/models/repository_graph.dart';

class GraphNodeTile extends StatelessWidget {
  const GraphNodeTile({
    super.key,
    required this.node,
    this.compact = false,
  });

  final RepositoryGraphNode node;
  final bool compact;

  Color _riskColor() {
    final risk = node.risk ?? 0;
    if (risk >= 0.7) {
      return AppTheme.danger;
    }
    if (risk >= 0.35) {
      return AppTheme.amber;
    }
    return AppTheme.signal;
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final riskColor = _riskColor();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(node.name, style: textTheme.titleMedium),
                      const SizedBox(height: 6),
                      Text(node.path.isEmpty ? '/' : node.path, style: textTheme.bodySmall),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: riskColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'risk ${(node.risk ?? 0).toStringAsFixed(2)}',
                    style: textTheme.labelLarge?.copyWith(color: riskColor),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '${node.type} • ${node.alignment ?? 'alignment unknown'}',
              style: textTheme.bodyMedium,
            ),
            if (node.purpose != null) ...[
              const SizedBox(height: 6),
              Text(node.purpose!, style: textTheme.bodyMedium),
            ],
            if (!compact) ...[
              const SizedBox(height: 10),
              Text(
                'Children: ${node.children.length} • Files: ${node.descendantFileCount} • Directories: ${node.descendantDirectoryCount}',
                style: textTheme.bodyMedium,
              ),
              if (node.children.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Includes: ${node.children.take(4).map((child) => child.name).join(', ')}',
                  style: textTheme.labelLarge,
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}