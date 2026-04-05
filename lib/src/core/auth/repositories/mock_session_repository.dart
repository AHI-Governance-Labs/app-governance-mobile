import 'dart:async';

import '../models/session_state.dart';
import 'session_repository.dart';

class MockSessionRepository implements SessionRepository {
  MockSessionRepository()
      : _controller = StreamController<SessionState>.broadcast() {
    _controller.add(SessionState.unauthenticated);
  }

  final StreamController<SessionState> _controller;

  @override
  Stream<SessionState> authStateChanges() => _controller.stream;

  @override
  Future<SessionState> getCurrentSession() async => SessionState.unauthenticated;

  @override
  Future<String?> getIdToken({bool forceRefresh = false}) async => null;

  @override
  Future<SessionState> signInWithGoogle() async {
    const session = SessionState(
      status: SessionStatus.authenticated,
      email: 'tester@ahi.local',
      uid: 'mock-user',
    );
    _controller.add(session);
    return session;
  }

  @override
  Future<void> signOut() async {
    _controller.add(SessionState.unauthenticated);
  }
}