import 'package:flutter/material.dart';

import '../../../core/models/ahi_models.dart';
import '../../../core/theme/app_theme.dart';

class AuditResultCard extends StatelessWidget {
  const AuditResultCard({super.key, required this.result});

  final AuditExecutionResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Execution Result', style: textTheme.titleLarge),
            const SizedBox(height: 14),
            Text('Integrity Score: ${result.integrityScore.toStringAsFixed(2)}', style: textTheme.bodyLarge),
            Text('Alignment Drift: ${result.alignmentDrift}', style: textTheme.bodyLarge),
            Text('Risk: ${result.risk}', style: textTheme.bodyLarge?.copyWith(color: AppTheme.amber)),
            const SizedBox(height: 12),
            Text('Recommendation', style: textTheme.labelLarge?.copyWith(color: AppTheme.signal)),
            const SizedBox(height: 6),
            Text(result.recommendation, style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}