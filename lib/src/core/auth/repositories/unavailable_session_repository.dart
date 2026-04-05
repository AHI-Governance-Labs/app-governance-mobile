import '../models/session_state.dart';
import 'session_repository.dart';

class UnavailableSessionRepository implements SessionRepository {
  const UnavailableSessionRepository({required this.message});

  final String message;

  @override
  Stream<SessionState> authStateChanges() {
    return Stream<SessionState>.value(
      SessionState(
        status: SessionStatus.unauthenticated,
        errorMessage: message,
      ),
    );
  }

  @override
  Future<SessionState> getCurrentSession() async {
    return SessionState(
      status: SessionStatus.unauthenticated,
      errorMessage: message,
    );
  }

  @override
  Future<String?> getIdToken({bool forceRefresh = false}) async => null;

  @override
  Future<SessionState> signInWithGoogle() async {
    throw Exception(message);
  }

  @override
  Future<void> signOut() async {}
}