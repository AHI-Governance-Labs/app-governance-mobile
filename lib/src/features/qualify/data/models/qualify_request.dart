class QualifyRequest {
  const QualifyRequest({
    required this.name,
    required this.email,
    required this.organization,
    required this.tier,
    required this.systemType,
    required this.urgency,
    required this.confidentiality,
    required this.message,
    this.website = '',
  });

  final String name;
  final String email;
  final String organization;
  final String tier;
  final String systemType;
  final String urgency;
  final String confidentiality;
  final String message;
  final String website;

  Map<String, dynamic> toJson() {
    final payload = <String, dynamic>{
      'name': name,
      'email': email,
      'organization': organization,
      'tier': tier,
      'systemType': systemType,
      'urgency': urgency,
      'confidentiality': confidentiality,
      'message': message,
      'website': website,
    };

    return payload;
  }
}