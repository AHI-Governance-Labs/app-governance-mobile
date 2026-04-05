import 'package:firebase_auth/firebase_auth.dart';

import 'auth/presentation/session_controller.dart';
import 'auth/repositories/firebase_session_repository.dart';
import 'auth/repositories/mock_session_repository.dart';
import 'auth/repositories/unavailable_session_repository.dart';
import 'auth/services/auth_smoke_test_service.dart';
import 'config/app_environment.dart';
import 'config/firebase_runtime_options.dart';
import 'network/api_client.dart';
import 'repositories/ahi_read_repository.dart';
import '../features/audit/data/repositories/ahi_audit_repository.dart';
import '../features/audit/data/repositories/audit_repository.dart';
import '../features/audit/data/repositories/mock_audit_repository.dart';
import '../features/audit/data/services/audit_api_service.dart';
import '../features/overview/data/repositories/ahi_overview_repository.dart';
import '../features/overview/data/repositories/mock_overview_repository.dart';
import '../features/overview/data/repositories/overview_repository.dart';
import '../features/overview/data/services/overview_api_service.dart';
import '../features/qualify/data/repositories/ahi_qualify_repository.dart';
import '../features/qualify/data/repositories/mock_qualify_repository.dart';
import '../features/qualify/data/repositories/qualify_repository.dart';
import '../features/qualify/data/services/qualify_api_service.dart';
import '../features/qualify/data/services/qualify_draft_store.dart';
import '../features/swarm/data/repositories/ahi_swarm_repository.dart';
import '../features/swarm/data/repositories/mock_swarm_repository.dart';
import '../features/swarm/data/repositories/swarm_repository.dart';
import '../features/swarm/data/services/swarm_api_service.dart';

class AppDependencies {
  AppDependencies({
    required this.sessionController,
    required this.authSmokeTestService,
    required this.auditRepository,
    required this.qualifyRepository,
    required this.qualifyDraftStore,
    required this.overviewRepository,
    required this.swarmRepository,
    required this.ahiReadRepository,
  });

  final SessionController sessionController;
  final AuthSmokeTestService authSmokeTestService;
  final AuditRepository auditRepository;
  final QualifyRepository qualifyRepository;
  final QualifyDraftStore qualifyDraftStore;
  final OverviewRepository overviewRepository;
  final SwarmRepository swarmRepository;
  final AhiReadRepository ahiReadRepository;

  factory AppDependencies.create() {
    final sessionRepository = FirebaseRuntimeOptions.isConfigured
        ? FirebaseSessionRepository(FirebaseAuth.instance)
        : UnavailableSessionRepository(
            message: FirebaseRuntimeOptions.configurationHint,
          );
    final sessionController = SessionController(repository: sessionRepository);
    final apiClient = ApiClient(
      baseUrl: AppEnvironment.ahiBaseUrl,
      tokenProvider: sessionRepository.getIdToken,
    );

    return AppDependencies(
      sessionController: sessionController,
      authSmokeTestService: AuthSmokeTestService(
        apiClient: apiClient,
        tokenProvider: sessionRepository.getIdToken,
      ),
      auditRepository: AhiAuditRepository(
        apiService: AuditApiService(apiClient),
      ),
      qualifyRepository: AhiQualifyRepository(
        apiService: QualifyApiService(apiClient),
      ),
      qualifyDraftStore: const QualifyDraftStore(),
      overviewRepository: AhiOverviewRepository(
        apiService: OverviewApiService(apiClient),
      ),
      swarmRepository: AhiSwarmRepository(
        apiService: SwarmApiService(apiClient),
      ),
      ahiReadRepository: const MockAhiReadRepository(),
    );
  }

  factory AppDependencies.createForTesting() {
    final sessionRepository = MockSessionRepository();
    final apiClient = ApiClient(
      baseUrl: AppEnvironment.ahiBaseUrl,
      tokenProvider: sessionRepository.getIdToken,
    );

    return AppDependencies(
      sessionController: SessionController(repository: sessionRepository),
      authSmokeTestService: AuthSmokeTestService(
        apiClient: apiClient,
        tokenProvider: sessionRepository.getIdToken,
      ),
      auditRepository: const MockAuditRepository(),
      qualifyRepository: const MockQualifyRepository(),
      qualifyDraftStore: const QualifyDraftStore(),
      overviewRepository: const MockOverviewRepository(),
      swarmRepository: const MockSwarmRepository(),
      ahiReadRepository: const MockAhiReadRepository(),
    );
  }
}