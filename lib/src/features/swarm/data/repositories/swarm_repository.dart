import '../models/repository_graph.dart';

abstract class SwarmRepository {
  Future<RepositoryGraph> getRepositoryGraph();
}