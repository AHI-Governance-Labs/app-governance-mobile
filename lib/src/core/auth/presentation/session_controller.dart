import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/session_state.dart';
import '../repositories/session_repository.dart';

class SessionController extends ChangeNotifier {
  SessionController({required SessionRepository repository})
      : _repository = repository;

  final SessionRepository _repository;

  SessionState state = SessionState.loading;
  bool isSubmitting = false;
  StreamSubscription<SessionState>? _subscription;

  Future<void> initialize() async {
    state = await _repository.getCurrentSession();
    notifyListeners();

    _subscription?.cancel();
    _subscription = _repository.authStateChanges().listen((session) {
      state = session;
      isSubmitting = false;
      notifyListeners();
    });
  }

  Future<void> signInWithGoogle() async {
    isSubmitting = true;
    state = SessionState.loading;
    notifyListeners();

    try {
      state = await _repository.signInWithGoogle();
    } catch (error) {
      state = SessionState(
        status: SessionStatus.unauthenticated,
        errorMessage: error.toString(),
      );
    }

    isSubmitting = false;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _repository.signOut();
    state = SessionState.unauthenticated;
    notifyListeners();
  }

  Future<String?> getIdToken({bool forceRefresh = false}) {
    return _repository.getIdToken(forceRefresh: forceRefresh);
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}