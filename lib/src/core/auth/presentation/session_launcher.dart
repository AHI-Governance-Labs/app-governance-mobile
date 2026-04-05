import 'package:flutter/material.dart';

import '../models/session_state.dart';
import '../../../core/theme/app_theme.dart';
import 'session_controller.dart';

class SessionLauncher extends StatelessWidget {
  const SessionLauncher({super.key, required this.controller});

  final SessionController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final state = controller.state;

        if (state.status == SessionStatus.loading && !controller.isSubmitting) {
          return _SessionBadge(
            label: 'Session loading',
            icon: const SizedBox(
              width: 14,
              height: 14,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            onTap: null,
          );
        }

        if (state.isAuthenticated) {
          return PopupMenuButton<String>(
            tooltip: 'Session',
            onSelected: (value) {
              if (value == 'signOut') {
                controller.signOut();
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem<String>(
                value: 'signOut',
                child: Text('Sign out'),
              ),
            ],
            child: _SessionBadge(
              label: state.email ?? 'Connected',
              icon: const Icon(Icons.verified_user, size: 16),
              onTap: () {},
            ),
          );
        }

        return _SessionBadge(
          label: 'Sign in',
          icon: const Icon(Icons.login, size: 16),
          onTap: () => showDialog<void>(
            context: context,
            builder: (_) => _SessionDialog(controller: controller),
          ),
        );
      },
    );
  }
}

class _SessionBadge extends StatelessWidget {
  const _SessionBadge({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppTheme.panel,
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              icon,
              const SizedBox(width: 8),
              Text(label, style: Theme.of(context).textTheme.labelLarge),
            ],
          ),
        ),
      ),
    );
  }
}

class _SessionDialog extends StatefulWidget {
  const _SessionDialog({required this.controller});

  final SessionController controller;

  @override
  State<_SessionDialog> createState() => _SessionDialogState();
}

class _SessionDialogState extends State<_SessionDialog> {
  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppTheme.panel,
      title: const Text('AHI Session'),
      content: AnimatedBuilder(
        animation: widget.controller,
        builder: (context, _) {
          final errorMessage = widget.controller.state.errorMessage;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Use the same Google OAuth flow that AHI uses on the web. After Firebase signs the session in, the app can mint a real ID token for private AHI requests.',
              ),
              if (errorMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  errorMessage,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppTheme.danger),
                ),
              ],
            ],
          );
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Close'),
        ),
        FilledButton(
          onPressed: () async {
            final navigator = Navigator.of(context);

            await widget.controller.signInWithGoogle();

            if (!mounted) {
              return;
            }

            if (widget.controller.state.isAuthenticated) {
              navigator.pop();
            }
          },
          child: const Text('Continue with Google'),
        ),
      ],
    );
  }
}