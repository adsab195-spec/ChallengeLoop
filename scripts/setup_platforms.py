from pathlib import Path
import re, plistlib
p=Path('android/app/src/main/AndroidManifest.xml')
s=p.read_text(); s=s.replace('<application','<uses-permission android:name="android.permission.RECORD_AUDIO" />\n    <application',1) if 'android.permission.RECORD_AUDIO' not in s else s
s=s.replace('android:label="challenge_loop"','android:label="ChallengeLoop"'); p.write_text(s)
for p in Path('android/app').glob('build.gradle*'):
 s=p.read_text(); s=re.sub(r'minSdk\s*=\s*flutter.minSdkVersion','minSdk = 23',s); s=re.sub(r'minSdkVersion\s+flutter.minSdkVersion','minSdkVersion 23',s); p.write_text(s)
p=Path('ios/Runner/Info.plist'); d=plistlib.loads(p.read_bytes()); d['NSMicrophoneUsageDescription']='Record your voice for challenges.'; d['CFBundleDisplayName']='ChallengeLoop'; p.write_bytes(plistlib.dumps(d))
