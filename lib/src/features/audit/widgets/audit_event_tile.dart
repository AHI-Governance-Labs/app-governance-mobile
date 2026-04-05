import 'package:flutter/material.dart';

import '../data/models/decision_trace.dart';
import '../../../core/theme/app_theme.dart';

class AuditEventTile extends StatelessWidget {
  const AuditEventTile({super.key, required this.trace});

  final DecisionTrace trace;

  Color _resultColor() {
    switch (trace.displayStatus.toLowerCase()) {
      case 'ok':
      case 'stable':
      case 'resolved':
        return AppTheme.signal;
      case 'warning':
      case 'review_required':
      case 'watch':
        return AppTheme.amber;
      case 'critical':
      case 'fail':
      case 'blocked':
        return AppTheme.danger;
      case 'OK':
      default:
        return AppTheme.steel;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final resultColor = _resultColor();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 74,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: resultColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                trace.timestamp ?? 'Trace',
                textAlign: TextAlign.center,
                style: textTheme.labelLarge?.copyWith(color: resultColor),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(trace.displayTitle, style: textTheme.titleMedium),
                  if (trace.displaySummary != null) ...[
                    const SizedBox(height: 8),
                    Text(trace.displaySummary!, style: textTheme.bodyMedium),
                  ],
                  const SizedBox(height: 8),
                  Text(
                    'Status: ${trace.displayStatus}',
                    style: textTheme.bodyMedium?.copyWith(color: resultColor),
                  ),
                  if (trace.cycle != null)
                    Text('Cycle: ${trace.cycle}', style: textTheme.bodyMedium),
                  if (trace.actor != null)
                    Text('Actor: ${trace.actor}', style: textTheme.bodyMedium),
                  if (trace.source != null)
                    Text('Source: ${trace.source}', style: textTheme.bodyMedium),
                  if (trace.mode != null)
                    Text('Mode: ${trace.mode}', style: textTheme.bodyMedium),
                  if (trace.evidenceHash != null)
                    Text(
                      'Evidence: ${trace.evidenceHash}',
                      style: textTheme.labelLarge,
                    ),
                  const SizedBox(height: 8),
                  Text(
                    'Fields: ${trace.topLevelKeys.join(', ')}',
                    style: textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}