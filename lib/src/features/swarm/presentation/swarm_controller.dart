import 'package:flutter/foundation.dart';

import '../../../../src/core/network/api_exception.dart';
import '../data/models/repository_graph.dart';
import '../data/repositories/swarm_repository.dart';

enum SwarmStatus { loading, success, error }

class SwarmController extends ChangeNotifier {
  SwarmController({required SwarmRepository repository})
      : _repository = repository;

  final SwarmRepository _repository;

  SwarmStatus status = SwarmStatus.loading;
  RepositoryGraph? graph;
  String? errorMessage;

  Future<void> load() async {
    status = SwarmStatus.loading;
    errorMessage = null;
    notifyListeners();

    try {
      graph = await _repository.getRepositoryGraph();
      status = SwarmStatus.success;
    } on ApiException catch (error) {
      graph = null;
      errorMessage = error.message;
      status = SwarmStatus.error;
    } catch (_) {
      graph = null;
      errorMessage = 'Unable to load the private omega repository graph from AHI.';
      status = SwarmStatus.error;
    }

    notifyListeners();
  }

  List<RepositoryGraphNode> get primaryBranches {
    return graph?.root.children ?? const [];
  }

  List<RepositoryGraphNode> get highRiskNodes {
    final root = graph?.root;
    if (root == null) {
      return const [];
    }

    final nodes = <RepositoryGraphNode>[];

    void visit(RepositoryGraphNode node) {
      nodes.add(node);
      for (final child in node.children) {
        visit(child);
      }
    }

    for (final child in root.children) {
      visit(child);
    }

    nodes.sort(
      (left, right) => (right.risk ?? 0).compareTo(left.risk ?? 0),
    );
    return nodes.take(12).toList();
  }
}