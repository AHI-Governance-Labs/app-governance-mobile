import 'package:flutter/material.dart';

import '../../../../src/core/auth/presentation/session_controller.dart';
import '../data/models/repository_graph.dart';
import '../data/repositories/swarm_repository.dart';
import '../widgets/graph_node_tile.dart';
import 'swarm_controller.dart';

class SwarmScreen extends StatefulWidget {
  const SwarmScreen({
    super.key,
    required this.repository,
    required this.sessionController,
  });

  final SwarmRepository repository;
  final SessionController sessionController;

  @override
  State<SwarmScreen> createState() => _SwarmScreenState();
}

class _SwarmScreenState extends State<SwarmScreen> {
  late final SwarmController _controller = SwarmController(
    repository: widget.repository,
  );

  @override
  void initState() {
    super.initState();
    widget.sessionController.addListener(_handleSessionChange);
    _controller.load();
  }

  @override
  void dispose() {
    widget.sessionController.removeListener(_handleSessionChange);
    _controller.dispose();
    super.dispose();
  }

  void _handleSessionChange() {
    if (widget.sessionController.state.isAuthenticated &&
        _controller.status != SwarmStatus.loading) {
      _controller.load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Swarm')),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Text('Repository graph', style: textTheme.displaySmall),
              const SizedBox(height: 10),
              Text(
                'Swarm now reads the authenticated omega map from AHI and renders the operational repository structure directly from the canonical graph.',
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              if (_controller.status == SwarmStatus.loading)
                const Padding(
                  padding: EdgeInsets.only(top: 32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_controller.status == SwarmStatus.error)
                _SwarmInfoCard(
                  title: 'Repository map unavailable',
                  body: _controller.errorMessage ??
                      'Unable to load the private omega repository graph from AHI.',
                  actionLabel: 'Retry',
                  onPressed: _controller.load,
                )
              else ...[
                _GraphSummaryCard(graph: _controller.graph!),
                const SizedBox(height: 14),
                Text('Primary branches', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                ..._controller.primaryBranches.map(
                  (node) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GraphNodeTile(node: node),
                  ),
                ),
                const SizedBox(height: 10),
                Text('Highest risk nodes', style: textTheme.titleLarge),
                const SizedBox(height: 10),
                ..._controller.highRiskNodes.map(
                  (node) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GraphNodeTile(node: node, compact: true),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _GraphSummaryCard extends StatelessWidget {
  const _GraphSummaryCard({required this.graph});

  final RepositoryGraph graph;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(graph.root.name, style: textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('Type: ${graph.root.type}', style: textTheme.bodyMedium),
            Text(
              'Total files: ${graph.totalFiles ?? graph.root.descendantFileCount}',
              style: textTheme.bodyMedium,
            ),
            Text(
              'Mapped at: ${graph.lastMapped ?? 'unknown'}',
              style: textTheme.bodyMedium,
            ),
            Text(
              'Top-level branches: ${graph.root.children.length}',
              style: textTheme.bodyMedium,
            ),
            if (graph.root.purpose != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(graph.root.purpose!, style: textTheme.bodyLarge),
              ),
          ],
        ),
      ),
    );
  }
}

class _SwarmInfoCard extends StatelessWidget {
  const _SwarmInfoCard({
    required this.title,
    required this.body,
    required this.actionLabel,
    required this.onPressed,
  });

  final String title;
  final String body;
  final String actionLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(body, style: textTheme.bodyLarge),
            const SizedBox(height: 14),
            FilledButton(onPressed: onPressed, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}