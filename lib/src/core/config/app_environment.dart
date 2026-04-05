class AppEnvironment {
  static const ahiBaseUrl = String.fromEnvironment(
    'AHI_BASE_URL',
    defaultValue: 'https://www.ahigovernance.com',
  );

  static bool get hasConfiguredBaseUrl => ahiBaseUrl.trim().isNotEmpty;
}