import 'qualify_request.dart';

class QualifyResponse {
  const QualifyResponse({
    required this.ok,
    this.id,
    required this.notificationDelivered,
  });

  final bool ok;
  final String? id;
  final bool notificationDelivered;

  factory QualifyResponse.fromJson(
    Map<String, dynamic> json, {
    required QualifyRequest fallbackRequest,
  }) {
    final payload = json['data'] is Map<String, dynamic>
        ? json['data'] as Map<String, dynamic>
        : json;

    return QualifyResponse(
      ok: _readBool(payload, const ['ok']) ?? false,
      id: _readString(payload, const ['id', 'request_id', 'requestId']),
      notificationDelivered:
          _readBool(payload, const ['notificationDelivered', 'notification_delivered']) ??
              false,
    );
  }

  String summaryFor(QualifyRequest request) {
    if (!ok) {
      return 'AHI intake did not confirm acceptance for ${request.organization}.';
    }

    if (notificationDelivered) {
      return 'AHI intake accepted and notification delivery was confirmed.';
    }

    return 'AHI intake accepted, but notification delivery was not confirmed.';
  }

  static bool? _readBool(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is bool) {
        return value;
      }
      if (value is String) {
        if (value.toLowerCase() == 'true') {
          return true;
        }
        if (value.toLowerCase() == 'false') {
          return false;
        }
      }
    }
    return null;
  }

  static String? _readString(Map<String, dynamic> json, List<String> keys) {
    for (final key in keys) {
      final value = json[key];
      if (value is String && value.trim().isNotEmpty) {
        return value;
      }
    }
    return null;
  }
}