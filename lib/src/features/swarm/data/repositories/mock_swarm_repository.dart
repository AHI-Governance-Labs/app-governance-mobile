import '../../../../core/mock/ahi_mock_data.dart';
import '../models/repository_graph.dart';
import 'swarm_repository.dart';

class MockSwarmRepository implements SwarmRepository {
  const MockSwarmRepository();

  @override
  Future<RepositoryGraph> getRepositoryGraph() async {
    return RepositoryGraph(
      totalFiles: AhiMockData.agents.length,
      lastMapped: 'mock',
      root: RepositoryGraphNode(
        id: 'root',
        name: 'mock-root',
        path: '',
        type: 'directory',
        purpose: 'Mock topology root',
        alignment: 'stable',
        risk: 0.1,
        children: AhiMockData.systems
            .map(
              (system) => RepositoryGraphNode(
                id: system.id,
                name: system.name,
                path: system.id,
                type: 'directory',
                purpose: system.context,
                alignment: system.complianceLevel,
                risk: system.cycleDetected ? 0.8 : 0.2,
                children: AhiMockData.agents
                    .where((agent) => agent.systemId == system.id)
                    .map(
                      (agent) => RepositoryGraphNode(
                        id: '${system.id}/${agent.name}',
                        name: agent.name,
                        path: '${system.id}/${agent.name}',
                        type: 'file',
                        purpose: agent.model,
                        alignment: agent.status,
                        risk: agent.load / 100,
                        children: const [],
                      ),
                    )
                    .toList(),
              ),
            )
            .toList(),
      ),
    );
  }
}