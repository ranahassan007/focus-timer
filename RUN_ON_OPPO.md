# Run Focus Timer on Oppo (Windows)

## A) Preferred: build APK, then install (avoids `flutter run` DartWorker crash)

```powershell
cd C:\Downloaded\Digiskills\focus_timer

flutter config --jdk-dir="C:\Program Files\Android\Android Studio\jbr"
flutter clean
flutter pub get

flutter build apk --debug
adb devices
adb -s CPH2625 install -r build\app\outputs\flutter-apk\app-debug.apk
adb -s CPH2625 shell monkey -p com.ranahassan.focus_timer -c android.intent.category.LAUNCHER 1
```

If `adb` is not found, use the full path, for example:

```powershell
& "$env:LOCALAPPDATA\Android\Sdk\platform-tools\adb.exe" devices
```

## B) If you still want `flutter run`

1. Close Android Studio.
2. End stuck Java/Gradle processes in Task Manager (`java.exe`, `gradle`).
3. Open a **new** PowerShell window.
4. Run:

```powershell
cd C:\Downloaded\Digiskills\focus_timer
flutter clean
flutter pub get
flutter run -d CPH2625
```

## About the DartWorker crash

```
Could not start thread DartWorker: 22
```

That is a **Windows Flutter tooling** crash while talking to Gradle, not an error in the Focus Timer Dart UI code. Building the APK (`flutter build apk`) then installing with `adb` usually works around it.

## Built-in Kotlin

This project already migrated off `kotlin-android` to AGP built-in Kotlin.
