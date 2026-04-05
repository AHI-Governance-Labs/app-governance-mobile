import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../data/repositories/qualify_repository.dart';
import '../data/services/qualify_draft_store.dart';
import 'qualify_controller.dart';
import '../widgets/assessment_result_card.dart';
import '../widgets/question_card.dart';

class QualifyScreen extends StatefulWidget {
  const QualifyScreen({
    super.key,
    required this.repository,
    required this.draftStore,
  });

  static const routeName = '/qualify';

  final QualifyRepository repository;
  final QualifyDraftStore draftStore;

  @override
  State<QualifyScreen> createState() => _QualifyScreenState();
}

class _QualifyScreenState extends State<QualifyScreen> {
  late final QualifyController _controller = QualifyController(
    repository: widget.repository,
    draftStore: widget.draftStore,
  );

  @override
  void initState() {
    super.initState();
    _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<String> _recommendedPath(String tier, String urgency) {
    if (tier == 'Enterprise Compliance') {
      return const ['Private enterprise intake', 'Commercial scoping', 'Program deployment'];
    }
    if (urgency == 'Critical') {
      return const ['Technical Audit', 'Priority remediation review', 'Executive escalation'];
    }
    if (tier == 'Technical Audit') {
      return const ['Technical Audit', 'Evidence corridor', 'Board-ready delivery'];
    }
    return const ['CRI Quick Score', 'Evidence request', 'Decision packet'];
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Qualify'),
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          children: [
            Offstage(
              offstage: true,
              child: TextFormField(
                initialValue: _controller.website,
                onChanged: _controller.updateWebsite,
                decoration: const InputDecoration(labelText: 'Website'),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Start in the intake corridor.', style: textTheme.headlineSmall),
                    const SizedBox(height: 12),
                    Text(
                      'Qualify is the front door of the product. It routes pressure, identifies the right engagement path, and establishes a rigorous entry point before the user sees the control plane.',
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 18),
                    const Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        Chip(label: Text('Quick Score')),
                        Chip(label: Text('Technical Audit')),
                        Chip(label: Text('Enterprise Compliance')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            _TextEntryCard(
              label: 'Name',
              hint: 'Who is initiating the intake?',
              initialValue: _controller.name,
              keyboardType: TextInputType.name,
              onChanged: _controller.updateName,
            ),
            const SizedBox(height: 14),
            _TextEntryCard(
              label: 'Email',
              hint: 'Where should AHI respond?',
              initialValue: _controller.email,
              keyboardType: TextInputType.emailAddress,
              onChanged: _controller.updateEmail,
            ),
            const SizedBox(height: 14),
            _TextEntryCard(
              label: 'Organization',
              hint: 'Name of the organization or program owner',
              initialValue: _controller.organization,
              keyboardType: TextInputType.text,
              onChanged: _controller.updateOrganization,
            ),
            const SizedBox(height: 14),
            QuestionCard(
              step: 'Q01',
              question: 'Which AHI intake tier should this case enter?',
              options: const ['CRI Quick Score', 'Technical Audit', 'Enterprise Compliance'],
              selectedValue: _controller.tier,
              onSelected: _controller.updateTier,
            ),
            const SizedBox(height: 14),
            QuestionCard(
              step: 'Q02',
              question: 'Which system type best describes the active system?',
              options: const ['LLMs', 'Multi-agent systems', 'Autonomous agents', 'Decision engines'],
              selectedValue: _controller.systemType,
              onSelected: _controller.updateSystemType,
            ),
            const SizedBox(height: 14),
            QuestionCard(
              step: 'Q03',
              question: 'How urgent is the current pressure?',
              options: const ['Low', 'Medium', 'High', 'Critical'],
              selectedValue: _controller.urgency,
              onSelected: _controller.updateUrgency,
            ),
            const SizedBox(height: 14),
            QuestionCard(
              step: 'Q04',
              question: 'What confidentiality handling does the case require?',
              options: const ['Standard', 'Confidential', 'Restricted'],
              selectedValue: _controller.confidentiality,
              onSelected: _controller.updateConfidentiality,
            ),
            const SizedBox(height: 18),
            _TextEntryCard(
              label: 'Message',
              hint: 'Describe system context, pressure, incidents, or evidence expectations.',
              initialValue: _controller.message,
              keyboardType: TextInputType.multiline,
              maxLines: 5,
              onChanged: _controller.updateMessage,
            ),
            const SizedBox(height: 18),
            AssessmentResultCard(
              statusLabel: 'Urgency',
              statusValue: _controller.urgency,
              path: _recommendedPath(_controller.tier, _controller.urgency),
              summary:
                  '${_controller.organization.isEmpty ? 'The organization' : _controller.organization} is being routed into ${_controller.tier} for ${_controller.systemType} under ${_controller.confidentiality.toLowerCase()} handling.',
            ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: _controller.status == QualifyRequestStatus.loading
                  ? null
                  : () => _controller.submit(),
              child: Text(
                _controller.status == QualifyRequestStatus.loading
                    ? 'Sending Intake to AHI...'
                    : 'Submit Intake to AHI',
              ),
            ),
            if (_controller.status == QualifyRequestStatus.loading) ...[
              const SizedBox(height: 16),
              const Center(child: CircularProgressIndicator()),
            ],
            if (_controller.status == QualifyRequestStatus.success &&
                _controller.result != null) ...[
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AHI submission accepted', style: textTheme.titleLarge),
                      const SizedBox(height: 10),
                      Text(
                        _controller.result!.summaryFor(_controller.currentRequest),
                        style: textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 12),
                      Text('ok: ${_controller.result!.ok}', style: textTheme.bodyLarge),
                      Text('id: ${_controller.result!.id ?? 'pending'}', style: textTheme.bodyLarge),
                      Text(
                        'notificationDelivered: ${_controller.result!.notificationDelivered}',
                        style: textTheme.bodyLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            if (_controller.status == QualifyRequestStatus.error &&
                _controller.errorMessage != null) ...[
              const SizedBox(height: 18),
              Card(
                color: AppTheme.panel,
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Submission error',
                        style: textTheme.titleLarge?.copyWith(color: AppTheme.danger),
                      ),
                      const SizedBox(height: 10),
                      Text(_controller.errorMessage!, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            Card(
              color: AppTheme.panel,
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Qualification logic', style: textTheme.titleLarge),
                    const SizedBox(height: 10),
                    Text(
                      'This wizard maps UI labels to canonical AHI enums before submission: tier, urgency, and confidentiality are normalized in the controller, while systemType and message remain free-form business inputs.',
                      style: textTheme.bodyMedium,
                    ),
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

class _TextEntryCard extends StatelessWidget {
  const _TextEntryCard({
    required this.label,
    required this.hint,
    required this.initialValue,
    required this.keyboardType,
    required this.onChanged,
    this.maxLines = 1,
  });

  final String label;
  final String hint;
  final String initialValue;
  final TextInputType keyboardType;
  final ValueChanged<String> onChanged;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        child: TextFormField(
          initialValue: initialValue,
          keyboardType: keyboardType,
          maxLines: maxLines,
          onChanged: onChanged,
          decoration: InputDecoration(
            labelText: label,
            hintText: hint,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }
}