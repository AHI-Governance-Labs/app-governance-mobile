import 'package:flutter/material.dart';

import '../../../core/models/ahi_models.dart';
import '../../../core/theme/app_theme.dart';

class MetricCard extends StatelessWidget {
  const MetricCard({super.key, required this.metric});

  final MetricValue metric;

  Color _accentColor() {
    switch (metric.alertLevel) {
      case 'Safe':
        return AppTheme.signal;
      case 'Warning':
        return AppTheme.amber;
      case 'Critical':
      case 'Emergency':
        return AppTheme.danger;
      default:
        return AppTheme.steel;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = _accentColor();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(metric.name, style: textTheme.labelLarge),
            const Spacer(),
            Text(
              metric.unit == null ? metric.value.toStringAsFixed(2) : '${metric.value.toStringAsFixed(2)} ${metric.unit}',
              style: textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '${metric.humanLabel} • ${metric.alertLevel}',
                    style: textTheme.bodyMedium?.copyWith(color: accent),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(metric.status.toUpperCase(), style: textTheme.labelMedium),
          ],
        ),
      ),
    );
  }
}