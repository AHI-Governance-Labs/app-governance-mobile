import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../config/firebase_runtime_options.dart';
import '../models/session_state.dart';
import 'session_repository.dart';

class FirebaseSessionRepository implements SessionRepository {
  FirebaseSessionRepository(
    this._firebaseAuth, {
    GoogleSignIn? googleSignIn,
  }) : _googleSignIn = googleSignIn;

  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn? _googleSignIn;

  @override
  Stream<SessionState> authStateChanges() {
    return _firebaseAuth.authStateChanges().map(_mapUser);
  }

  @override
  Future<SessionState> getCurrentSession() async {
    return _mapUser(_firebaseAuth.currentUser);
  }

  @override
  Future<String?> getIdToken({bool forceRefresh = false}) async {
    return _firebaseAuth.currentUser?.getIdToken(forceRefresh);
  }

  @override
  Future<SessionState> signInWithGoogle() async {
    if (kIsWeb) {
      final provider = GoogleAuthProvider()
        ..addScope('email')
        ..addScope('profile')
        ..setCustomParameters(<String, String>{
          'prompt': 'select_account',
        });

      final credential = await _firebaseAuth.signInWithPopup(provider);
      return _mapUser(credential.user);
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.iOS:
        final googleSignIn = _googleSignIn ??
            GoogleSignIn(
              scopes: const ['email', 'profile'],
              clientId: FirebaseRuntimeOptions.iosClientId.isEmpty
                  ? null
                  : FirebaseRuntimeOptions.iosClientId,
              serverClientId: FirebaseRuntimeOptions.webClientId.isEmpty
                  ? null
                  : FirebaseRuntimeOptions.webClientId,
            );
        final googleUser = await googleSignIn.signIn();
        if (googleUser == null) {
          throw FirebaseAuthException(
            code: 'google-sign-in-cancelled',
            message: 'Google sign-in was cancelled before Firebase authentication completed.',
          );
        }

        final googleAuth = await googleUser.authentication;
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );
        final userCredential = await _firebaseAuth.signInWithCredential(
          credential,
        );
        return _mapUser(userCredential.user);
      case TargetPlatform.macOS:
      case TargetPlatform.linux:
      case TargetPlatform.windows:
      case TargetPlatform.fuchsia:
      throw FirebaseAuthException(
          code: 'google-sign-in-desktop-unsupported',
          message:
              'Native desktop Google sign-in is not configured in this app. Use the web OAuth flow for desktop smoke tests.',
        );
    }
  }

  @override
  Future<void> signOut() async {
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS)) {
      await _googleSignIn?.signOut();
    }
    await _firebaseAuth.signOut();
  }

  SessionState _mapUser(User? user) {
    if (user == null) {
      return SessionState.unauthenticated;
    }

    return SessionState(
      status: SessionStatus.authenticated,
      email: user.email,
      uid: user.uid,
    );
  }
}