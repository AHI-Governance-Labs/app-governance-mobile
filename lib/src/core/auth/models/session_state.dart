enum SessionStatus { loading, authenticated, unauthenticated }

class SessionState {
  const SessionState({
    required this.status,
    this.email,
    this.uid,
    this.errorMessage,
  });

  final SessionStatus status;
  final String? email;
  final String? uid;
  final String? errorMessage;

  bool get isAuthenticated => status == SessionStatus.authenticated;

  static const loading = SessionState(status: SessionStatus.loading);
  static const unauthenticated =
      SessionState(status: SessionStatus.unauthenticated);
}