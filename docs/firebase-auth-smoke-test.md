# Firebase Auth Smoke Test

The app accepts Firebase and smoke-test values only through runtime configuration.
No Firebase secrets or AHI credentials are stored in source files.

Required runtime values:

- `AHI_BASE_URL`
- `FIREBASE_API_KEY`
- `FIREBASE_APP_ID`
- `FIREBASE_MESSAGING_SENDER_ID`
- `FIREBASE_PROJECT_ID`

Optional Firebase runtime values:

- `FIREBASE_AUTH_DOMAIN`
- `FIREBASE_STORAGE_BUCKET`
- `FIREBASE_IOS_BUNDLE_ID`
- `FIREBASE_ANDROID_CLIENT_ID`
- `FIREBASE_IOS_CLIENT_ID`
- `FIREBASE_WEB_CLIENT_ID`

Authenticated smoke-test values:

- `AHI_AUTH_SMOKE_ENABLED=true`
- `AHI_AUTH_SMOKE_PATH=/api/omega/telemetry?limit=1`

Platform requirements:

- Android: place `google-services.json` in `android/app/`, register the app SHA-1 and SHA-256 in Firebase, and ensure the Firebase Android app uses `com.ahigovernance.ahi_governance_app`.
- iOS: place `GoogleService-Info.plist` in `ios/Runner/`, ensure the Firebase iOS app uses `com.ahigovernance.ahiGovernanceApp`, and set `GOOGLE_REVERSED_CLIENT_ID` in `ios/Flutter/AhiFirebase.xcconfig` to the reversed client ID from the plist.
- Windows/Desktop: this app does not assume native desktop Google Sign-In. Use the web OAuth flow for desktop smoke tests.
- Common: enable the Google provider in Firebase Auth and ensure the web OAuth client is allowed for the app origin used in Flutter web.

Example PowerShell command:

```powershell
flutter run -d windows \
  --dart-define=AHI_BASE_URL=https://www.ahigovernance.com \
  --dart-define=FIREBASE_API_KEY=... \
  --dart-define=FIREBASE_APP_ID=... \
  --dart-define=FIREBASE_MESSAGING_SENDER_ID=... \
  --dart-define=FIREBASE_PROJECT_ID=... \
  --dart-define=FIREBASE_AUTH_DOMAIN=... \
  --dart-define=FIREBASE_WEB_CLIENT_ID=... \
  --dart-define=AHI_AUTH_SMOKE_ENABLED=true \
  --dart-define=AHI_AUTH_SMOKE_PATH=/api/omega/telemetry?limit=1
```

Expected log sequence:

- `AHI_AUTH_SMOKE waiting_for_google_login ...`
- complete Google OAuth in the running app
- `AHI_AUTH_SMOKE token_ok ...`
- `AHI_AUTH_SMOKE success ...`

Important token sequence:

- Google Sign-In obtains Google credentials.
- Firebase Auth consumes those Google credentials.
- The app obtains the Firebase ID token from `FirebaseAuth.currentUser.getIdToken()`.
- The app sends that Firebase ID token to AHI as `Authorization: Bearer <Firebase ID token>`.

The AHI backend should never receive a raw Google access token as the final bearer token.