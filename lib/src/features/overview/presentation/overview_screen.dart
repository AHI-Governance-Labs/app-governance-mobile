import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../data/repositories/overview_repository.dart';
import 'overview_controller.dart';
import '../widgets/metric_card.dart';

class OverviewScreen extends StatefulWidget {
  const OverviewScreen({super.key, required this.repository});

  final OverviewRepository repository;

  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  late final OverviewController _controller =
      OverviewController(repository: widget.repository);

  @override
  void initState() {
    super.initState();
    _controller.load();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Overview')),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          if (_controller.status == OverviewStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (_controller.status == OverviewStatus.error || _controller.state == null) {
            return Padding(
              padding: const EdgeInsets.all(20),
              child: Card(
                color: AppTheme.panel,
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Omega state unavailable', style: textTheme.titleLarge),
                      const SizedBox(height: 10),
                      Text(
                        _controller.errorMessage ?? 'The public omega surface is not available right now.',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }

          final state = _controller.state!;
          final metrics = _controller.liveMetrics;
          final coverageRatio = state.observation?.coverageRatio;
          final recentSignals = state.observation?.recentSignals ?? const <String>[];

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('The Control Plane', style: textTheme.displaySmall),
                      const SizedBox(height: 12),
                      Text(
                        'Omega is currently in ${state.mode ?? 'unknown'} mode with ${state.ethicalAlignment ?? 'unknown'} ethical alignment.',
                        style: textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _StatusChip(label: 'mode: ${state.mode ?? 'unknown'}', accent: AppTheme.signal),
                          _StatusChip(label: 'cycle: ${state.currentCycle?.toString() ?? 'n/a'}', accent: AppTheme.steel),
                          _StatusChip(
                            label: coverageRatio == null
                                ? 'coverage unavailable'
                                : 'coverage ${(coverageRatio * 100).toStringAsFixed(0)}%',
                            accent: coverageRatio == null ? AppTheme.amber : AppTheme.signal,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              if (metrics.isEmpty)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Text(
                      'The public omega surface did not expose metric cards for this response. The screen is intentionally degraded instead of mixing mock values as if they were live.',
                      style: textTheme.bodyMedium,
                    ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: metrics.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: MediaQuery.sizeOf(context).width > 900 ? 2 : 1,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                  ),
                  itemBuilder: (context, index) => MetricCard(metric: metrics[index]),
                ),
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Public omega surface', style: textTheme.titleLarge),
                      const SizedBox(height: 10),
                      Text(
                        'This screen now reads from GET /api/omega/state. Only fields exposed by that public AHI surface are shown as live. Missing fields stay degraded instead of being backfilled with mock data.',
                        style: textTheme.bodyMedium,
                      ),
                      if (recentSignals.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        Text('Recent signals', style: textTheme.labelLarge),
                        const SizedBox(height: 8),
                        ...recentSignals.take(2).map(
                              (signal) => Padding(
                                padding: const EdgeInsets.only(bottom: 6),
                                child: Text(signal, style: textTheme.bodyMedium),
                              ),
                            ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.accent});

  final String label;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: accent)),
    );
  }
}