class AuthSmokeTestConfig {
  static const enabled = bool.fromEnvironment('AHI_AUTH_SMOKE_ENABLED');
  static const path = String.fromEnvironment(
    'AHI_AUTH_SMOKE_PATH',
    defaultValue: '/api/omega/telemetry?limit=1',
  );

  static String get configurationHint {
    return 'Set AHI_AUTH_SMOKE_ENABLED=true and sign in with Google in the app to run the authenticated smoke test.';
  }
}