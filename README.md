# ChallengeLoop
Flutter starter source for Android and iOS. Requires Flutter stable, Android SDK, and Xcode on macOS for iOS.

From this directory run `flutter create --platforms=android,ios --org com.challengeloop .` then `flutter pub get`.
Add `<uses-permission android:name="android.permission.RECORD_AUDIO" />` directly inside the Android manifest root in android/app/src/main/AndroidManifest.xml. In ios/Runner/Info.plist add `<key>NSMicrophoneUsageDescription</key><string>Record your voice for challenges.</string>` inside the main dict. Set Android minSdk to at least 23 and iOS deployment target to at least 12 (or higher as required by installed dependencies).
Run `flutter analyze`, then `flutter run` on a device. For Android release use `flutter build apk`; for iOS configure your own signing in Xcode and use `flutter build ipa`.

Six local games. Voice uses PCM WAV reversal and approximate spectral/duration similarity, not speech recognition. Beat Copy currently uses visual pulses. Best scores are local. No server or account. No production signing, multiplayer, sharing, or daily challenges included. Source not compiled or device tested in the generation environment. No FidelKeys files or signing keys reused.

## GitHub automatic builds
Extract the repository ZIP and upload all contents, including `.github` and `scripts`, to the root of a new GitHub repository on main. Actions automatically builds on pushes to main/master. Alternatively select Actions > Build ChallengeLoop APK > Run workflow. Download ChallengeLoop-APK from the completed run's Artifacts. To publish to Releases, supply a release tag in the manual workflow or push a v* tag. The APK uses Flutter's default debug signing for initial testing; configure a persistent private release keystore before distribution. The optional iOS workflow produces an unsigned app, not an installable IPA. Apple signing is required. Workflows have not been executed in this environment.

## Windows repository updater
Create an empty GitHub repository named ChallengeLoop. Install Git for Windows, then double-click update_repo.bat and enter the repository URL. You can set REPO_URL inside the script to skip the prompt next time. The script preserves unrelated files and pushes source updates to trigger Actions.

The voice waveform is decorative animation, not a measured microphone level.
