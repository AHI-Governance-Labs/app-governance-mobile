import 'package:flutter/material.dart';

import 'src/core/app_dependencies.dart';
import 'src/core/navigation/main_navigation.dart';
import 'src/core/theme/app_theme.dart';

class AhiGovernanceApp extends StatelessWidget {
  AhiGovernanceApp({super.key, AppDependencies? dependencies})
      : _dependencies = dependencies ?? AppDependencies.create();

  final AppDependencies _dependencies;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AHI Governance',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(),
      initialRoute: MainNavigation.routeName,
      routes: {
        MainNavigation.routeName: (_) => MainNavigation(dependencies: _dependencies),
      },
    );
  }
}