# 🚀 Hướng Dẫn Chạy Photo Social App

## ⚠️ Yêu Cầu Trước Tiên

Đảm bảo bạn đã cài đặt:
- ✅ Flutter SDK (phiên bản 3.0+)
- ✅ Dart SDK (phiên bản 3.0+)
- ✅ Android Studio hoặc Xcode (tuỳ theo platform)
- ✅ Git

Kiểm tra cài đặt:
```bash
flutter --version
dart --version
```

---

## 📋 Bước 1: Chuẩn Bị Dự Án

### 1.1 Mở Terminal/CMD trong thư mục dự án
```bash
cd "d:\ki1nam4\laptrinhmobile\thuchanh\buoi1\New folder"
```

### 1.2 Cài đặt Dependencies
```bash
flutter pub get
```

**Kết quả mong đợi:**
- Sẽ tải khoảng 15-20 packages
- Tạo file `pubspec.lock`
- Không có lỗi đỏ

---

## 🔐 Bước 2: Cấu Hình Firebase

### 2.1 Tạo Firebase Project
1. Truy cập: https://console.firebase.google.com
2. Click **"Create a new project"**
3. Nhập tên: `photo-social-app`
4. Chọn vị trí: `Vietnam`
5. Click **"Create project"**

### 2.2 Thêm App Android
1. Vào Firebase Console → Project của bạn
2. Click **"Add app"** → Chọn **Android**
3. Nhập **Package name**: `com.example.photo_social_app`
4. Download file `google-services.json`
5. Đặt vào: `android/app/google-services.json`

### 2.3 Thêm App iOS (nếu cần)
1. Click **"Add app"** → Chọn **iOS**
2. Nhập **Bundle ID**: `com.example.photoSocialApp`
3. Download file `GoogleService-Info.plist`
4. Đặt vào: `ios/Runner/GoogleService-Info.plist`

### 2.4 Cấu Hình Firebase Options
1. Mở file: `lib/firebase_options.dart`
2. Tìm đến dòng có `apiKey: 'YOUR_API_KEY'`
3. Thay thế các giá trị:
   - `apiKey`: từ Firebase Console → Settings
   - `appId`: từ Firebase Console → Settings
   - `messagingSenderId`: từ Firebase Console → Settings
   - `projectId`: tên project bạn vừa tạo
   - `storageBucket`: từ Firebase Console → Settings

**Firebase Console Settings path:**
Project Settings → Cloud Messaging / General tab

---

## 🖼️ Bước 3: Cấu Hình Cloudinary

### 3.1 Tạo Cloudinary Account
1. Truy cập: https://cloudinary.com
2. Click **"Sign up for free"**
3. Nhập email → Verify
4. Lấy **Cloud Name** từ Dashboard

### 3.2 Tạo Upload Preset
1. Vào **Settings** → **Upload**
2. Scroll xuống **"Upload presets"**
3. Click **"Add upload preset"**
4. Nhập tên: `photo_social_app`
5. **Folder**: `photo_social_app`
6. **Unsigned**: ON ✅ (rất quan trọng!)
7. Click **"Save"**

### 3.3 Cấu Hình Service Locator
1. Mở file: `lib/service_locator.dart`
2. Tìm dòng:
```dart
final cloudinaryUrl = 'https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/image/upload';
final cloudinaryPreset = 'YOUR_UPLOAD_PRESET';
```

3. Thay thế:
```dart
final cloudinaryUrl = 'https://api.cloudinary.com/v1_1/YOUR_ACTUAL_CLOUD_NAME/image/upload';
final cloudinaryPreset = 'photo_social_app';
```

**Ví dụ:**
- Cloud Name: `abc123xyz`
- URL sẽ là: `https://api.cloudinary.com/v1_1/abc123xyz/image/upload`

---

## 📱 Bước 4: Chuẩn Bị Device/Emulator

### Tùy Chọn A: Android Emulator
```bash
# Kiểm tra emulators
flutter emulators

# Chạy emulator
flutter emulators --launch Pixel_5_API_30

# Chờ emulator khởi động (1-2 phút)
```

### Tùy Chọn B: iPhone Simulator (macOS)
```bash
open -a Simulator
```

### Tùy Chọn C: Physical Device
1. Kết nối USB
2. Bật USB Debugging (Android)
3. Hoặc Trust computer (iOS)

---

## ▶️ Bước 5: Chạy Ứng Dụng

### 5.1 Chạy lần đầu
```bash
flutter run
```

**Khi nào hoàn tất:**
- App hiển thị trên device/emulator
- Thấy trang Login

### 5.2 Chạy lại (sau khi chỉnh sửa code)
```bash
# Hot reload
r
# Hot restart
R
# Quit
q
```

---

## 🧪 Bước 6: Test Ứng Dụng

### 6.1 Chạy Unit Tests
```bash
flutter test
```

### 6.2 Test End-to-End
1. **Đăng ký tài khoản mới**
   - Email: `test@example.com`
   - Username: `testuser`
   - Password: `Test@123`

2. **Tạo bài viết**
   - Ấn nút **"+"** (FAB)
   - Chọn ảnh từ thư viện
   - Nhập mô tả
   - Ấn **"Create"**

3. **Kiểm tra upload**
   - Ảnh phải xuất hiện trong feed
   - URL phải từ Cloudinary (https://res.cloudinary.com/...)

4. **Kiểm tra real-time**
   - Mở 2 thiết bị/emulator khác nhau
   - Đăng nhập 2 tài khoản khác nhau
   - Tạo bài viết trên thiết bị 1
   - Thiết bị 2 sẽ cập nhật tự động

---

## 🐛 Troubleshooting

### Lỗi: "Could not find google-services.json"
**Giải pháp:**
```
1. Download từ Firebase Console
2. Đặt vào: android/app/google-services.json
3. Chạy: flutter clean
4. Chạy: flutter pub get
5. Chạy: flutter run
```

### Lỗi: "Firebase initialization failed"
**Giải pháp:**
- Kiểm tra Firebase credentials trong `firebase_options.dart`
- Đảm bảo `apiKey` không bị thiếu
- Kiểm tra project ID có đúng không

### Lỗi: "Cloudinary upload failed"
**Giải pháp:**
- Kiểm tra Cloud Name có đúng không
- Kiểm tra Upload Preset có "Unsigned" = ON
- Kiểm tra kết nối Internet

### Lỗi: "Image picker không hoạt động"
**Giải pháp:**
- Android: Kiểm tra `android/app/src/main/AndroidManifest.xml` có permissions không
- iOS: Kiểm tra `ios/Runner/Info.plist` có permissions không
- Chạy: `flutter clean && flutter pub get && flutter run`

### Lỗi: "Emulator quá chậm"
**Giải pháp:**
- Dùng physical device thay vì emulator
- Hoặc tăng RAM cho emulator
- Hoặc dùng emulator khác (Genymotion, BlueStacks)

---

## 📊 Kiểm Tra Trạng Thái

### Kiểm tra Flutter Setup
```bash
flutter doctor
```

**Kết quả mong đợi:**
```
✓ Flutter
✓ Dart
✓ Android toolchain (hoặc ✓ Xcode)
✓ Android Studio (hoặc ✓ VS Code)
```

### Kiểm tra Dependencies
```bash
flutter pub get
flutter pub upgrade
```

### Kiểm tra Code Quality
```bash
flutter analyze
```

---

## 📝 Các Bước Tóm Tắt

| Bước | Công Việc | Lệnh |
|------|----------|------|
| 1 | Cài dependencies | `flutter pub get` |
| 2 | Tạo Firebase project | Tại console.firebase.google.com |
| 3 | Cấu hình Firebase | Sửa `lib/firebase_options.dart` |
| 4 | Tạo Cloudinary account | Tại cloudinary.com |
| 5 | Cấu hình Cloudinary | Sửa `lib/service_locator.dart` |
| 6 | Chuẩn bị emulator/device | `flutter emulators --launch ...` |
| 7 | Chạy ứng dụng | `flutter run` |
| 8 | Test toàn bộ flow | Đăng ký → Đăng nhập → Tạo bài viết |

---

## ✅ Checklist Trước Khi Chạy

- [ ] Flutter SDK cài đặt (`flutter --version`)
- [ ] Dependencies cài đặt (`flutter pub get`)
- [ ] Firebase project tạo
- [ ] google-services.json tải về và đặt vào `android/app/`
- [ ] Firebase options cấu hình (`lib/firebase_options.dart`)
- [ ] Cloudinary account tạo
- [ ] Upload preset tạo (Unsigned = ON)
- [ ] Cloudinary options cấu hình (`lib/service_locator.dart`)
- [ ] Emulator/Device chuẩn bị và chạy
- [ ] Chạy `flutter run`

---

## 🎯 Sau Khi Chạy Thành Công

### Các Tính Năng Để Test:

1. **Authentication**
   - [ ] Sign Up
   - [ ] Sign In
   - [ ] Sign Out
   - [ ] Session persistence

2. **Post Creation**
   - [ ] Pick image
   - [ ] Upload to Cloudinary
   - [ ] Save metadata to Firestore
   - [ ] Display in feed

3. **Real-time Updates**
   - [ ] Create post on device 1
   - [ ] See on device 2 instantly

4. **Post Interaction**
   - [ ] Like post
   - [ ] View likes count

---

## 🔧 Development Tips

### Hot Reload
- Trong terminal chạy `flutter run`
- Sửa code
- Ấn `r` để reload (code changes only)
- Ấn `R` để restart (state reset)

### Debug Mode
- App chạy chậm hơn
- Có thể debug exceptions
- Sử dụng DevTools: `flutter pub global run devtools`

### Release Mode
```bash
flutter run --release
```

---

## 📚 Tài Liệu Tham Khảo

- **README.md** - Tổng quan dự án
- **CLOUDINARY_SETUP.md** - Chi tiết Cloudinary
- **PLATFORM_SETUP.md** - Cấu hình Android/iOS
- **API_INTEGRATION.md** - Advanced patterns
- **ARCHITECTURE.md** - Clean Architecture explanation

---

## ❓ Cần Giúp?

Nếu gặp lỗi:
1. Kiểm tra `flutter doctor`
2. Chạy `flutter clean && flutter pub get`
3. Xem messages lỗi chi tiết
4. Kiểm tra Troubleshooting section ở trên

**Chúc bạn thành công! 🎉**
