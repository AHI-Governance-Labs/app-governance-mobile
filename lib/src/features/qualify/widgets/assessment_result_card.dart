import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class AssessmentResultCard extends StatelessWidget {
  const AssessmentResultCard({
    super.key,
    required this.statusLabel,
    required this.statusValue,
    required this.path,
    required this.summary,
  });

  final String statusLabel;
  final String statusValue;
  final List<String> path;
  final String summary;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AHI Governance Assessment', style: textTheme.titleLarge),
            const SizedBox(height: 10),
            Text('$statusLabel: $statusValue', style: textTheme.bodyLarge?.copyWith(color: AppTheme.signal)),
            const SizedBox(height: 10),
            Text(summary, style: textTheme.bodyMedium),
            const SizedBox(height: 14),
            ...path.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    const Icon(Icons.chevron_right, color: AppTheme.signal),
                    Expanded(child: Text(item, style: textTheme.bodyLarge)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}