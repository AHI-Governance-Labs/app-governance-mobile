import 'package:shared_preferences/shared_preferences.dart';

class QualifyDraft {
  const QualifyDraft({
    required this.name,
    required this.email,
    required this.organization,
    required this.tier,
    required this.systemType,
    required this.urgency,
    required this.confidentiality,
    required this.message,
  });

  final String name;
  final String email;
  final String organization;
  final String tier;
  final String systemType;
  final String urgency;
  final String confidentiality;
  final String message;
}

class QualifyDraftStore {
  const QualifyDraftStore();

  static const _nameKey = 'qualify_draft_name';
  static const _emailKey = 'qualify_draft_email';
  static const _organizationKey = 'qualify_draft_organization';
  static const _tierKey = 'qualify_draft_tier';
  static const _systemTypeKey = 'qualify_draft_system_type';
  static const _urgencyKey = 'qualify_draft_urgency';
  static const _confidentialityKey = 'qualify_draft_confidentiality';
  static const _messageKey = 'qualify_draft_message';

  Future<QualifyDraft?> loadDraft() async {
    final prefs = await SharedPreferences.getInstance();
    final name = prefs.getString(_nameKey);
    final email = prefs.getString(_emailKey);
    final organization = prefs.getString(_organizationKey);
    final tier = prefs.getString(_tierKey);
    final systemType = prefs.getString(_systemTypeKey);
    final urgency = prefs.getString(_urgencyKey);
    final confidentiality = prefs.getString(_confidentialityKey);
    final message = prefs.getString(_messageKey);

    if (name == null ||
        email == null ||
        organization == null ||
        tier == null ||
        systemType == null ||
        urgency == null ||
        confidentiality == null ||
        message == null) {
      return null;
    }

    return QualifyDraft(
      name: name,
      email: email,
      organization: organization,
      tier: tier,
      systemType: systemType,
      urgency: urgency,
      confidentiality: confidentiality,
      message: message,
    );
  }

  Future<void> saveDraft(QualifyDraft draft) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, draft.name);
    await prefs.setString(_emailKey, draft.email);
    await prefs.setString(_organizationKey, draft.organization);
    await prefs.setString(_tierKey, draft.tier);
    await prefs.setString(_systemTypeKey, draft.systemType);
    await prefs.setString(_urgencyKey, draft.urgency);
    await prefs.setString(_confidentialityKey, draft.confidentiality);
    await prefs.setString(_messageKey, draft.message);
  }
}