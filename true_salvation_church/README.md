# True Salvation Church (TSC) Android + iPhone app

This is a Flutter source-code starter project, not a compiled APK or iOS app. It displays the official church website and includes a menu for Home, Live Worship, Sermons, Prayer Requests, Testimonies, Events, Giving, and Contact.

## Setup in VS Code / terminal
1. Install Flutter SDK, Android Studio (for Android SDK), and VS Code with Flutter extension.
2. Extract this ZIP, then open a terminal inside the extracted folder.
3. Run `flutter create --platforms=android,ios --org com.truesalvationchurch .` to generate platform folders (Android/iOS are not included in this ZIP).
4. Run `flutter pub get`.
5. Android: edit `android/app/src/main/AndroidManifest.xml` to add `<uses-permission android:name="android.permission.INTERNET" />` directly under `<manifest>` (before `<application>`).
6. Run `flutter run` with a connected device/emulator.
7. Android APK: `flutter build apk --release` (check signing settings before public distribution). Output is typically `build/app/outputs/flutter-apk/app-release.apk`.
8. iPhone: on a Mac with Xcode, configure Apple signing and run `flutter build ipa` for distribution, or `flutter run` for local testing.

## Notes
- The site requires internet access; app content is not offline.
- The app loads the website's existing forms and giving page; it does not collect or store personal information itself.
- External payment and video flows must be tested on both platforms.
- Before public store submission, obtain church permission, replace the default launcher icon, set a unique app identifier, test navigation and platform permissions, and review app-store requirements.
- Push notifications are not included in this starter version.
- The source has not been compiled or device-tested in this environment.
