import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../qualify/presentation/qualify_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const routeName = '/';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF7F7F4), Color(0xFFE9F0EA), Color(0xFFE1E6EB)],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: AppTheme.ink.withValues(alpha: 0.08)),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.shield_outlined, size: 18),
                      SizedBox(width: 8),
                      Text('AHI Governance // Mobile control plane'),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text('Control plane for governed AI systems.',
                    style: textTheme.displaySmall),
                const SizedBox(height: 14),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 680),
                  child: Text(
                    'This starter focuses the app on qualification, audit readiness, and commercial routing instead of a generic mobile shell. It is the right foundation for turning /qualify into a working product.',
                    style: textTheme.bodyLarge,
                  ),
                ),
                const SizedBox(height: 22),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    Chip(label: Text('Qualification routing')),
                    Chip(label: Text('Evidence intake')),
                    Chip(label: Text('Audit readiness')),
                    Chip(label: Text('Executive delivery')),
                  ],
                ),
                const SizedBox(height: 28),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Start with the shortest revenue path.',
                            style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 12),
                        Text(
                          'The first module maps directly to the engagement corridor: qualify urgency, route to the right service, and move the client into intake without losing context.',
                          style: textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: () => Navigator.pushNamed(context, QualifyScreen.routeName),
                          child: const Text('Open Qualification Flow'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                GridView.count(
                  crossAxisCount: MediaQuery.sizeOf(context).width > 920 ? 2 : 1,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: MediaQuery.sizeOf(context).width > 920 ? 1.38 : 1.12,
                  children: const [
                    _ModuleCard(
                      title: 'Qualification Corridor',
                      eyebrow: 'Commercial intake',
                      description:
                          'Guides visitors into Quick Score, Technical Audit, or Enterprise Compliance based on urgency, exposure, and confidentiality.',
                      accent: AppTheme.signal,
                      icon: Icons.route,
                    ),
                    _ModuleCard(
                      title: 'Evidence Intake',
                      eyebrow: 'Operational handoff',
                      description:
                          'Collects traces, policies, screenshots, logs, and known incidents without forcing email-driven chaos.',
                      accent: AppTheme.steel,
                      icon: Icons.inventory_2_outlined,
                    ),
                    _ModuleCard(
                      title: 'Audit Readiness',
                      eyebrow: 'Governance layer',
                      description:
                          'Frames control gaps, escalation triggers, and posture signals before commercial or regulatory pressure gets worse.',
                      accent: AppTheme.danger,
                      icon: Icons.policy_outlined,
                    ),
                    _ModuleCard(
                      title: 'Executive Delivery',
                      eyebrow: 'Decision support',
                      description:
                          'Packages findings into operator-facing dossiers and board-ready memos with direct next-step recommendations.',
                      accent: Color(0xFFC19A34),
                      icon: Icons.auto_graph_outlined,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.title,
    required this.eyebrow,
    required this.description,
    required this.accent,
    required this.icon,
  });

  final String title;
  final String eyebrow;
  final String description;
  final Color accent;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: accent),
            ),
            const Spacer(),
            Text(
              eyebrow.toUpperCase(),
              style: textTheme.labelMedium?.copyWith(
                letterSpacing: 1.1,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
            const SizedBox(height: 8),
            Text(title, style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Text(description, style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}