# CivicLoop for Android and Web

This project has both Android and web platform folders. It contains the same
CivicLoop accounts, image-rich dashboard, waste scanner, transformation ideas,
daily quests, environmental impact, reporting, schematic map and settings.
Notifications and old checklist labels remain removed.

## Windows: build an Android APK

1. Install the Flutter stable SDK and Android Studio. In Android Studio's SDK
   Manager install Android SDK Platform 36, Android SDK Build-Tools, Platform
   Tools, Android SDK Command-line Tools, and NDK (side by side) 27.0.12077973
   plus CMake. A Java 17 or compatible newer JDK is required.
2. Extract this ZIP and open its inner `civiloop` folder in VS Code. This is the
   folder containing `pubspec.yaml`, `android` and `lib`.
3. Run the following in the terminal:

   ```powershell
   flutter doctor --android-licenses
   flutter doctor
   flutter pub get
   flutter build apk --release
   ```

   Review and accept the required Android SDK licences if you agree to them.
   You can instead double-click BUILD_ANDROID.bat from the extracted folder
   after Android tooling is installed. It opens the correct project directory
   automatically.

4. The universal demo APK will be at
   `build\app\outputs\flutter-apk\app-release.apk`. Copy it to an Android phone
   and install it if you trust the source. Android may prompt you to allow
   installation from the app used to open the APK. Disable that setting again
   afterwards. The project currently uses Flutter's test/debug signing config;
   publication needs a private release signing key and production review.

## Run directly over USB

Enable developer options and USB debugging on your own phone, connect it to
the laptop, approve the debugging prompt, then run:

```powershell
flutter devices
flutter run
```

Choose the Android device if Flutter asks. The installed APK can run without
an attached laptop. Online photos and any configured AI endpoint still require
Internet access.

## Web

```powershell
flutter pub get
flutter run -d chrome --web-port 8000
```

For the included compiled web version, serve `build/web` over HTTP:

```powershell
python -m http.server 8000 --directory build/web
```

Open http://localhost:8000 on your laptop. If you run flutter clean, it will
delete the prebuilt output; regenerate it using flutter build web.

## What's mobile-ready

- Android application label and custom launcher icon.
- Internet access and foreground location permissions; the image picker opens
  Android's camera or photo picker when selected. No broad storage permission.
- Mobile-safe profile badge layout, horizontally scrolling reward cards,
  wrapping problem status chips, wrapping map controls and GPS availability.
- Device-local registration and email/password verification. No accounts,
  points or sessions sync to the web browser or a different phone. Use a unique
  demo password.
- The map remains schematic. GPS can be captured after permission is granted;
  this is not a live Google Maps integration. Waste detection defaults to
  description-based offline classification. Real vision detection needs a
  trusted configured backend.

## Verification

The Flutter analyzer reported no errors (legacy non-blocking lints remain).
All ten automated tests passed, including desktop and 360x800 mobile navigation
and mobile registration/login/logout. A fresh Flutter web build succeeded.
Actual phone hardware, camera permissions, GPS and production backend
integration require testing on your own device.
