# Hướng dẫn Cấu hình Android & iOS

## Android Setup

### 1. Cấu hình Permissions

Chỉnh sửa `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET" />
<uses-permission android:name="android.permission.READ_MEDIA_IMAGES" />
<uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />
```

### 2. Cấu hình Firebase

1. Tải `google-services.json` từ Firebase Console
2. Đặt trong `android/app/`
3. Chỉnh sửa `android/build.gradle`:

```gradle
buildscript {
    repositories {
        google()
        mavenCentral()
    }

    dependencies {
        classpath 'com.android.tools.build:gradle:7.3.0'
        classpath 'com.google.gms:google-services:4.3.15'
        classpath 'com.google.firebase:firebase-crashlytics-gradle:2.9.7'
    }
}
```

### 3. Cấu hình App Gradle

Chỉnh sửa `android/app/build.gradle`:

```gradle
apply plugin: 'com.android.application'
apply plugin: 'kotlin-android'
apply plugin: 'com.google.gms.google-services'

android {
    compileSdkVersion 34

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = '1.8'
    }

    defaultConfig {
        applicationId "com.example.photo_social_app"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode 1
        versionName "1.0"
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}

flutter {
    source '../..'
}

dependencies {
    implementation 'com.google.firebase:firebase-core'
    implementation 'com.google.firebase:firebase-auth'
    implementation 'com.google.firebase:firebase-firestore'
}
```

### 4. Signing Release Build

Tạo key store:

```bash
keytool -genkey -v -keystore ~/key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias key
```

Tạo `android/key.properties`:

```properties
storePassword=<password>
keyPassword=<password>
keyAlias=key
storeFile=<path to key.jks>
```

## iOS Setup

### 1. Cấu hình Permissions

Chỉnh sửa `ios/Runner/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <!-- Other configs -->
    
    <!-- Camera and Photo Library Permissions -->
    <key>NSPhotoLibraryUsageDescription</key>
    <string>We need access to your photo library to upload photos</string>
    
    <key>NSCameraUsageDescription</key>
    <string>We need camera access to take photos</string>
    
    <key>NSPhotoLibraryAddUsageDescription</key>
    <string>We need access to save photos</string>
    
    <!-- Internet Permission -->
    <key>NSAllowsArbitraryLoads</key>
    <true/>
    
    <!-- Firebase Config -->
    <key>FirebaseAppName</key>
    <string>Photo Social</string>
    
</dict>
</plist>
```

### 2. Cấu hình Firebase

1. Tải `GoogleService-Info.plist` từ Firebase Console
2. Mở `ios/Runner.xcworkspace` (NOT Runner.xcodeproj)
3. Drag & drop `GoogleService-Info.plist` vào Xcode
4. Chọn target `Runner`

### 3. Pod Dependencies

Chạy:

```bash
cd ios
pod install --repo-update
cd ..
```

Nếu có lỗi, thử:

```bash
rm -rf Pods
rm Podfile.lock
cd ios
pod install --repo-update
cd ..
```

### 4. Build Settings (Xcode)

1. Mở `ios/Runner.xcworkspace`
2. Chọn `Runner` target
3. Build Settings:
   - Set `iOS Deployment Target` = 11.0
   - Verify `Signing Certificate`

### 5. Run iOS App

```bash
flutter run -d ios
```

## Build Commands

### Debug Build

```bash
# Android
flutter run

# iOS
flutter run -d ios

# Both
flutter pub get
flutter clean
flutter run
```

### Release Build

```bash
# Android
flutter build apk
flutter build appbundle

# iOS
flutter build ios
```

### Web (if needed)

```bash
flutter run -d web-server
flutter build web
```

## Troubleshooting

### Android Issues

#### Build Fails
```bash
flutter clean
flutter pub get
flutter run
```

#### Gradle Sync Failed
- Update Android Studio
- Update gradle version
- Clear `.gradle` folder

#### Permission Denied
- Check `AndroidManifest.xml`
- Verify `build.gradle` plugins

### iOS Issues

#### Pod Install Fails
```bash
rm -rf Pods Podfile.lock
pod repo update
pod install
```

#### Firebase SDK Issues
- Ensure `GoogleService-Info.plist` is added
- Check Build Phases for plist

#### Deployment Target Error
- Set minimum iOS 11.0
- Update Podfile target

## Device Configuration

### Android Device
```bash
# List devices
adb devices

# Connect specific device
flutter run -d <device-id>

# Enable WiFi debugging
adb connect <ip-address>:5555
```

### iOS Device
```bash
# Pair device in Xcode
# Xcode → Window → Devices and Simulators

# Run on device
flutter run -d ios
```

## Environment Variables

Tạo `.env` file (nếu cần):

```env
FIREBASE_PROJECT_ID=your-project-id
CLOUDINARY_CLOUD_NAME=your-cloud-name
CLOUDINARY_UPLOAD_PRESET=your-upload-preset
```

Load trong Dart:
```dart
import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  await dotenv.load();
  runApp(const MyApp());
}
```

## Production Checklist

- [ ] Firebase Security Rules cấu hình
- [ ] Cloudinary API credentials bảo mật
- [ ] Environment variables đã đặt
- [ ] Tests vượt qua
- [ ] App icons và splash screens cấu hình
- [ ] Version số cập nhật
- [ ] Release notes viết
- [ ] Privacy policy và ToS sẵn sàng

## Deployment

### Google Play Store
1. Create account on Play Console
2. Create app
3. Build release APK/AAB
4. Upload to Play Console
5. Fill store listing
6. Submit for review

### Apple App Store
1. Create account on App Store Connect
2. Create app
3. Build release IPA
4. Upload via Xcode or Transporter
5. Fill app information
6. Submit for review

---

Tài liệu này sẽ giúp bạn cấu hình Android và iOS cho Photo Social App.
