import '../models/omega_state.dart';
import '../services/overview_api_service.dart';
import 'overview_repository.dart';

class AhiOverviewRepository implements OverviewRepository {
  AhiOverviewRepository({required OverviewApiService apiService})
      : _apiService = apiService;

  final OverviewApiService _apiService;

  @override
  Future<OmegaState> getOmegaState() async {
    final json = await _apiService.fetchOmegaState();
    return OmegaState.fromJson(json);
  }
}