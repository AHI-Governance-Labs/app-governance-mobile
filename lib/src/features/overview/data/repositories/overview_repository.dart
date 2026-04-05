import '../models/omega_state.dart';

abstract class OverviewRepository {
  Future<OmegaState> getOmegaState();
}