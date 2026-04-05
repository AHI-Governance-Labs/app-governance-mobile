import '../../../../core/network/api_exception.dart';
import '../models/repository_graph.dart';
import '../services/swarm_api_service.dart';
import 'swarm_repository.dart';

class AhiSwarmRepository implements SwarmRepository {
  AhiSwarmRepository({required SwarmApiService apiService})
      : _apiService = apiService;

  final SwarmApiService _apiService;

  @override
  Future<RepositoryGraph> getRepositoryGraph() async {
    final payload = await _apiService.fetchRepositoryGraph();
    if (payload is! Map) {
      throw ApiException('AHI repository map returned an unexpected payload.');
    }

    final json = payload.map((key, value) => MapEntry(key.toString(), value));
    if (json['root'] is! Map) {
      throw ApiException('AHI repository map is missing the root graph node.');
    }

    return RepositoryGraph.fromJson(json);
  }
}