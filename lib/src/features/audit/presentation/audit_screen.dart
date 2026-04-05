import 'package:flutter/material.dart';

import '../../../../src/core/auth/presentation/session_controller.dart';
import '../data/repositories/audit_repository.dart';
import 'audit_controller.dart';
import '../widgets/audit_event_tile.dart';

class AuditScreen extends StatefulWidget {
  const AuditScreen({
    super.key,
    required this.repository,
    required this.sessionController,
  });

  final AuditRepository repository;
  final SessionController sessionController;

  @override
  State<AuditScreen> createState() => _AuditScreenState();
}

class _AuditScreenState extends State<AuditScreen> {
  late final AuditController _controller = AuditController(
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
        _controller.status != AuditStatus.loading) {
      _controller.load();
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Audit Ledger')),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Text('Decision trace ledger', style: textTheme.displaySmall),
              const SizedBox(height: 10),
              Text(
                'Audit now reads the private omega trace directly from AHI. If the ledger is empty, the app shows that empty state instead of projecting mock decisions.',
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              if (_controller.status == AuditStatus.loading)
                const Padding(
                  padding: EdgeInsets.only(top: 32),
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (_controller.status == AuditStatus.error)
                _AuditInfoCard(
                  title: 'Trace unavailable',
                  body: _controller.errorMessage ??
                      'Unable to load the private omega trace from AHI.',
                  actionLabel: 'Retry',
                  onPressed: _controller.load,
                )
              else if (_controller.traces.isEmpty)
                _AuditInfoCard(
                  title: 'No decision traces yet',
                  body:
                      'AHI returned an empty trace ledger for /api/omega/trace at this moment. The screen is already live against the private backend and will show entries as soon as the canonical ledger emits them.',
                  actionLabel: 'Refresh',
                  onPressed: _controller.load,
                )
              else
                ..._controller.traces.map(
                  (trace) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: AuditEventTile(trace: trace),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _AuditInfoCard extends StatelessWidget {
  const _AuditInfoCard({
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