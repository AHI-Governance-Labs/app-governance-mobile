import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';

import 'app.dart';
import 'src/core/app_dependencies.dart';
import 'src/core/config/auth_smoke_test_config.dart';
import 'src/core/config/firebase_runtime_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (FirebaseRuntimeOptions.isConfigured) {
    await Firebase.initializeApp(
      options: FirebaseRuntimeOptions.currentPlatform,
    );
  }

  final dependencies = AppDependencies.create();
  await dependencies.sessionController.initialize();
  _configureAuthSmokeTest(dependencies);
  runApp(AhiGovernanceApp(dependencies: dependencies));
}

void _configureAuthSmokeTest(AppDependencies dependencies) {
  if (!AuthSmokeTestConfig.enabled) {
    return;
  }

  if (!FirebaseRuntimeOptions.isConfigured) {
    debugPrint(
      'AHI_AUTH_SMOKE skipped: Firebase runtime options are missing.',
    );
    return;
  }

  debugPrint('AHI_AUTH_SMOKE waiting_for_google_login path=${AuthSmokeTestConfig.path}');

  var hasRun = false;
  Future<void> runIfAuthenticated() async {
    if (hasRun) {
      return;
    }

    final session = dependencies.sessionController.state;
    if (!session.isAuthenticated) {
      return;
    }

    hasRun = true;

    final token = await dependencies.sessionController.getIdToken(
      forceRefresh: true,
    );
    if (token == null || token.trim().isEmpty) {
      debugPrint('AHI_AUTH_SMOKE token_missing uid=${session.uid ?? 'unknown'}');
      return;
    }

    debugPrint(
      'AHI_AUTH_SMOKE token_ok uid=${session.uid ?? 'unknown'} length=${token.length}',
    );

    try {
      final result = await dependencies.authSmokeTestService.run(
        path: AuthSmokeTestConfig.path,
      );
      debugPrint(
        'AHI_AUTH_SMOKE success endpoint=${result.path} shape=${result.payloadShape} items=${result.itemCount ?? 'n/a'} keys=${result.topLevelKeys.join(',')} token=${result.tokenPreview}',
      );
    } catch (error) {
      debugPrint(
        'AHI_AUTH_SMOKE failure endpoint=${AuthSmokeTestConfig.path} error=$error',
      );
    }
  }

  dependencies.sessionController.addListener(runIfAuthenticated);
  runIfAuthenticated();
}
