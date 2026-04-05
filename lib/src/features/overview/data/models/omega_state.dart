class OmegaTriad {
  const OmegaTriad({
    this.force,
    this.heart,
    this.shield,
    this.coherence,
  });

  final double? force;
  final double? heart;
  final double? shield;
  final double? coherence;

  factory OmegaTriad.fromJson(Map<String, dynamic> json) {
    return OmegaTriad(
      force: _readDouble(json['force']),
      heart: _readDouble(json['heart']),
      shield: _readDouble(json['shield']),
      coherence: _readDouble(json['coherence']),
    );
  }
}

class OmegaObservation {
  const OmegaObservation({
    this.mappedDomains = const [],
    this.targetCount,
    this.publishCandidate,
    this.coverageRatio,
    this.recentSignals = const [],
  });

  final List<String> mappedDomains;
  final int? targetCount;
  final bool? publishCandidate;
  final double? coverageRatio;
  final List<String> recentSignals;

  factory OmegaObservation.fromJson(Map<String, dynamic> json) {
    return OmegaObservation(
      mappedDomains: (json['mappedDomains'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(),
      targetCount: _readInt(json['targetCount']),
      publishCandidate: json['publishCandidate'] as bool?,
      coverageRatio: _readDouble(json['coverageRatio']),
      recentSignals: (json['recentSignals'] as List<dynamic>? ?? const [])
          .whereType<String>()
          .toList(),
    );
  }
}

class OmegaState {
  const OmegaState({
    this.coherence,
    this.entropy,
    this.respiration,
    this.surprise,
    this.currentCycle,
    this.lastUpdate,
    this.mode,
    this.ethicalAlignment,
    this.triad,
    this.observation,
    this.stableSeeds,
  });

  final double? coherence;
  final double? entropy;
  final double? respiration;
  final double? surprise;
  final int? currentCycle;
  final String? lastUpdate;
  final String? mode;
  final String? ethicalAlignment;
  final OmegaTriad? triad;
  final OmegaObservation? observation;
  final int? stableSeeds;

  factory OmegaState.fromJson(Map<String, dynamic> json) {
    return OmegaState(
      coherence: _readDouble(json['coherence']),
      entropy: _readDouble(json['entropy']),
      respiration: _readDouble(json['respiration']),
      surprise: _readDouble(json['surprise']),
      currentCycle: _readInt(json['currentCycle']),
      lastUpdate: json['lastUpdate'] as String?,
      mode: json['mode'] as String?,
      ethicalAlignment: json['ethicalAlignment'] as String?,
      triad: json['triad'] is Map<String, dynamic>
          ? OmegaTriad.fromJson(json['triad'] as Map<String, dynamic>)
          : null,
      observation: json['observation'] is Map<String, dynamic>
          ? OmegaObservation.fromJson(json['observation'] as Map<String, dynamic>)
          : null,
      stableSeeds: _readInt(json['stableSeeds']),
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