import '../models/omega_state.dart';
import 'overview_repository.dart';

class MockOverviewRepository implements OverviewRepository {
  const MockOverviewRepository();

  @override
  Future<OmegaState> getOmegaState() async {
    return const OmegaState(
      coherence: 0.725,
      entropy: 0.06,
      respiration: -0.8038,
      surprise: 0.10,
      currentCycle: 11472,
      lastUpdate: '2026-03-17T01:37:52.766Z',
      mode: 'somnolent',
      ethicalAlignment: 'evolving',
      stableSeeds: 3,
      triad: OmegaTriad(force: 1, heart: 1, shield: 1, coherence: 0.5),
      observation: OmegaObservation(
        mappedDomains: ['ahigovernance.com', 'sovereignsymbiosis.com'],
        targetCount: 4,
        publishCandidate: false,
        coverageRatio: 0.5,
        recentSignals: [
          'www.ahigovernance.com/dashboard :: review_required :: 1.2416',
        ],
      ),
    );
  }
}