import 'package:flutter/material.dart';

import '../app_dependencies.dart';
import '../auth/presentation/session_launcher.dart';
import '../../features/audit/presentation/audit_screen.dart';
import '../../features/overview/presentation/overview_screen.dart';
import '../../features/qualify/presentation/qualify_screen.dart';
import '../../features/run_audit/presentation/run_audit_screen.dart';
import '../../features/swarm/presentation/swarm_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key, required this.dependencies});

  static const routeName = '/';

  final AppDependencies dependencies;

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _currentIndex = 0;

  static const _items = [
    NavigationDestination(icon: Icon(Icons.rule_folder_outlined), label: 'Qualify'),
    NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: 'Overview'),
    NavigationDestination(icon: Icon(Icons.hub_outlined), label: 'Swarm'),
    NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Audit'),
    NavigationDestination(icon: Icon(Icons.play_circle_outline), label: 'Run Audit'),
  ];

  @override
  Widget build(BuildContext context) {
    final screens = [
      QualifyScreen(
        repository: widget.dependencies.qualifyRepository,
        draftStore: widget.dependencies.qualifyDraftStore,
      ),
      OverviewScreen(repository: widget.dependencies.overviewRepository),
      SwarmScreen(
        repository: widget.dependencies.swarmRepository,
        sessionController: widget.dependencies.sessionController,
      ),
      AuditScreen(
        repository: widget.dependencies.auditRepository,
        sessionController: widget.dependencies.sessionController,
      ),
      RunAuditScreen(repository: widget.dependencies.ahiReadRepository),
    ];

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(index: _currentIndex, children: screens),
          Positioned(
            top: 12,
            right: 16,
            child: SafeArea(
              child: SessionLauncher(controller: widget.dependencies.sessionController),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) => setState(() => _currentIndex = index),
            destinations: _items,
          ),
        ),
      ),
    );
  }
}