import 'package:flutter/foundation.dart';

import '../../../core/network/api_exception.dart';
import '../data/models/qualify_request.dart';
import '../data/models/qualify_response.dart';
import '../data/repositories/qualify_repository.dart';
import '../data/services/qualify_draft_store.dart';

enum QualifyRequestStatus { idle, loading, success, error }

class QualifyController extends ChangeNotifier {
  QualifyController({
    required QualifyRepository repository,
    required QualifyDraftStore draftStore,
  })  : _repository = repository,
        _draftStore = draftStore;

  final QualifyRepository _repository;
  final QualifyDraftStore _draftStore;

  static const Map<String, String> tierValueMap = {
    'CRI Quick Score': 'quick',
    'Technical Audit': 'technical',
    'Enterprise Compliance': 'enterprise',
  };

  static const Map<String, String> urgencyValueMap = {
    'Critical': 'immediate',
    'High': '30-days',
    'Medium': 'this-quarter',
    'Low': 'exploratory',
  };

  static const Map<String, String> confidentialityValueMap = {
    'Standard': 'standard',
    'Confidential': 'sensitive',
    'Restricted': 'strict',
  };

  String name = '';
  String email = '';
  String organization = '';
  String tier = 'Technical Audit';
  String systemType = 'Multi-agent systems';
  String urgency = 'High';
  String confidentiality = 'Confidential';
  String message = '';
  String website = '';
  QualifyRequestStatus status = QualifyRequestStatus.idle;
  QualifyResponse? result;
  String? errorMessage;

  String get backendTier => tierValueMap[tier] ?? 'technical';

  String get backendUrgency => urgencyValueMap[urgency] ?? '30-days';

  String get backendConfidentiality =>
      confidentialityValueMap[confidentiality] ?? 'sensitive';

  QualifyRequest get currentRequest => QualifyRequest(
        name: name.trim(),
        email: email.trim(),
        organization: organization.trim(),
        tier: backendTier,
        systemType: systemType,
        urgency: backendUrgency,
        confidentiality: backendConfidentiality,
        message: message.trim(),
        website: website.trim(),
      );

  Future<void> initialize() async {
    final draft = await _draftStore.loadDraft();
    if (draft == null) {
      return;
    }

    name = draft.name;
    email = draft.email;
    organization = draft.organization;
    tier = draft.tier;
    systemType = draft.systemType;
    urgency = draft.urgency;
    confidentiality = draft.confidentiality;
    message = draft.message;
    notifyListeners();
  }

  void updateName(String value) {
    name = value;
    _persistDraft();
    notifyListeners();
  }

  void updateEmail(String value) {
    email = value;
    _persistDraft();
    notifyListeners();
  }

  void updateOrganization(String value) {
    organization = value;
    _persistDraft();
    notifyListeners();
  }

  void updateTier(String value) {
    tier = value;
    _persistDraft();
    notifyListeners();
  }

  void updateSystemType(String value) {
    systemType = value;
    _persistDraft();
    notifyListeners();
  }

  void updateUrgency(String value) {
    urgency = value;
    _persistDraft();
    notifyListeners();
  }

  void updateConfidentiality(String value) {
    confidentiality = value;
    _persistDraft();
    notifyListeners();
  }

  void updateMessage(String value) {
    message = value;
    _persistDraft();
    notifyListeners();
  }

  void updateWebsite(String value) {
    website = value;
    notifyListeners();
  }

  Future<void> submit() async {
    final validationError = _validate();
    if (validationError != null) {
      status = QualifyRequestStatus.error;
      errorMessage = validationError;
      notifyListeners();
      return;
    }

    status = QualifyRequestStatus.loading;
    errorMessage = null;
    notifyListeners();

    final request = currentRequest;

    try {
      result = await _repository.submitIntake(request);
      if (result!.ok) {
        status = QualifyRequestStatus.success;
      } else {
        status = QualifyRequestStatus.error;
        errorMessage = 'AHI did not confirm the intake submission.';
      }
    } on ApiException catch (error) {
      status = QualifyRequestStatus.error;
      errorMessage = error.message;
    } catch (_) {
      status = QualifyRequestStatus.error;
      errorMessage = 'Unexpected failure while sending intake to AHI.';
    }

    notifyListeners();
  }

  String? _validate() {
    if (name.trim().isEmpty) {
      return 'Name is required.';
    }
    if (email.trim().isEmpty || !email.contains('@')) {
      return 'A valid email is required.';
    }
    if (organization.trim().isEmpty) {
      return 'Organization is required.';
    }
    if (message.trim().isEmpty) {
      return 'Message is required.';
    }
    return null;
  }

  void _persistDraft() {
    _draftStore.saveDraft(
      QualifyDraft(
        name: name,
        email: email,
        organization: organization,
        tier: tier,
        systemType: systemType,
        urgency: urgency,
        confidentiality: confidentiality,
        message: message,
      ),
    );
  }
}