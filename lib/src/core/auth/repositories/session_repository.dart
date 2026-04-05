import '../models/session_state.dart';

abstract class SessionRepository {
  Stream<SessionState> authStateChanges();

  Future<SessionState> getCurrentSession();

  Future<SessionState> signInWithGoogle();

  Future<void> signOut();

  Future<String?> getIdToken({bool forceRefresh = false});
}