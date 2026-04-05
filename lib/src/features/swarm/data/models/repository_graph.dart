class RepositoryGraphNode {
  const RepositoryGraphNode({
    required this.id,
    required this.name,
    required this.path,
    required this.type,
    required this.children,
    this.purpose,
    this.alignment,
    this.risk,
  });

  final String id;
  final String name;
  final String path;
  final String type;
  final String? purpose;
  final String? alignment;
  final double? risk;
  final List<RepositoryGraphNode> children;

  factory RepositoryGraphNode.fromJson(Map<String, dynamic> json) {
    return RepositoryGraphNode(
      id: _readString(json['id']) ?? _readString(json['path']) ?? 'node',
      name: _readString(json['name']) ?? 'node',
      path: _readString(json['path']) ?? '',
      type: _readString(json['type']) ?? 'unknown',
      purpose: _readString(json['purpose']),
      alignment: _readString(json['alignment']),
      risk: _readDouble(json['risk']),
      children: (json['children'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map(
            (item) => RepositoryGraphNode.fromJson(
              item.map((key, value) => MapEntry(key.toString(), value)),
            ),
          )
          .toList(),
    );
  }

  bool get isDirectory => type == 'directory';
  bool get isFile => type == 'file';

  int get descendantFileCount {
    if (isFile) {
      return 1;
    }
    return children.fold<int>(0, (sum, child) => sum + child.descendantFileCount);
  }

  int get descendantDirectoryCount {
    if (!isDirectory) {
      return 0;
    }
    return children.fold<int>(1, (sum, child) => sum + child.descendantDirectoryCount);
  }
}

class RepositoryGraph {
  const RepositoryGraph({
    required this.root,
    this.totalFiles,
    this.lastMapped,
  });

  final RepositoryGraphNode root;
  final int? totalFiles;
  final String? lastMapped;

  factory RepositoryGraph.fromJson(Map<String, dynamic> json) {
    return RepositoryGraph(
      root: RepositoryGraphNode.fromJson(
        (json['root'] as Map<dynamic, dynamic>).map(
          (key, value) => MapEntry(key.toString(), value),
        ),
      ),
      totalFiles: _readInt(json['totalFiles']),
      lastMapped: _readString(json['lastMapped']),
    );
  }
}

double? _readDouble(Object? value) {
  if (value is num) {
    return value.toDouble();
  }
  if (value is String) {
    return double.tryParse(value);
  }
  return null;
}

int? _readInt(Object? value) {
  if (value is int) {
    return value;
  }
  if (value is num) {
    return value.toInt();
  }
  if (value is String) {
    return int.tryParse(value);
  }
  return null;
}

String? _readString(Object? value) {
  if (value is String && value.trim().isNotEmpty) {
    return value.trim();
  }
  return null;
}