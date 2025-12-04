# Photo Social App

Một ứng dụng mạng xã hội chia sẻ ảnh được xây dựng bằng Flutter, sử dụng Firebase Authentication, Cloud Firestore, và Cloudinary.

## Tính năng

- ✅ **Xác thực người dùng**: Đăng ký và đăng nhập bằng email/mật khẩu
- ✅ **Tải ảnh lên**: Chọn ảnh từ thư viện và upload lên Cloudinary
- ✅ **Hiển thị danh sách ảnh**: Xem danh sách ảnh theo thời gian thực
- ✅ **Tương tác**: Like/Unlike các bài đăng
- ✅ **Clean Architecture**: Tách biệt rõ ràng giữa Data, Domain, và Presentation layers
- ✅ **State Management**: Sử dụng BLoC pattern
- ✅ **Unit Tests**: Kiểm thử các hàm business logic
- ✅ **Widget Tests**: Kiểm thử các thành phần UI

## Kiến trúc

Dự án theo **Clean Architecture** với ba layers chính:

```
lib/
├── data/
│   ├── datasources/       # Giao tiếp với APIs (Firebase, Cloudinary)
│   ├── models/            # Data models
│   └── repositories/      # Repository implementations
├── domain/
│   ├── entities/          # Pure Dart objects
│   ├── repositories/      # Repository interfaces
│   └── usecases/          # Business logic
└── presentation/
    ├── bloc/              # State management
    ├── pages/             # Screen pages
    └── widgets/           # Reusable widgets
```

## Yêu cầu

- Flutter 3.0+
- Dart 3.0+
- Firebase Account
- Cloudinary Account

## Cài đặt

### 1. Clone Repository
```bash
git clone <repo-url>
cd photo_social_app
```

### 2. Cài đặt Dependencies
```bash
flutter pub get
```

### 3. Cấu hình Firebase

#### Tạo Firebase Project
1. Truy cập [Firebase Console](https://console.firebase.google.com/)
2. Tạo project mới
3. Thêm ứng dụng Flutter
4. Download `google-services.json` (Android) và `GoogleService-Info.plist` (iOS)

#### Cập nhật Firebase Options
Chỉnh sửa `lib/firebase_options.dart`:

```dart
static const FirebaseOptions android = FirebaseOptions(
  apiKey: 'YOUR_ANDROID_API_KEY',
  appId: 'YOUR_ANDROID_APP_ID',
  messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
  projectId: 'YOUR_PROJECT_ID',
  storageBucket: 'YOUR_STORAGE_BUCKET',
);
```

### 4. Cấu hình Cloudinary

1. Truy cập [Cloudinary Dashboard](https://cloudinary.com/console)
2. Lấy `Cloud Name` và tạo `Upload Preset` (cho unsigned uploads)
3. Cập nhật `lib/service_locator.dart`:

```dart
cloudinaryUrl: 'https://api.cloudinary.com/v1_1/YOUR_CLOUD_NAME/image/upload',
cloudinaryPreset: 'YOUR_UPLOAD_PRESET',
```

### 5. Chạy Ứng dụng
```bash
flutter run
```

## Cấu trúc Dữ liệu

### Firebase Firestore Collections

#### Users Collection
```json
{
  "id": "user_id",
  "email": "user@example.com",
  "username": "username",
  "photoUrl": "https://...",
  "createdAt": "2024-01-01T00:00:00Z"
}
```

#### Posts Collection
```json
{
  "id": "post_id",
  "userId": "user_id",
  "username": "username",
  "imageUrl": "https://res.cloudinary.com/...",
  "description": "Post description",
  "createdAt": "2024-01-01T00:00:00Z",
  "likes": 10,
  "likedBy": ["user1", "user2"]
}
```

## Testing

### Unit Tests
```bash
# Chạy tất cả unit tests
flutter test

# Chạy test cụ thể
flutter test test/post_entity_test.dart
flutter test test/post_model_test.dart
flutter test test/create_post_usecase_test.dart
```

### Widget Tests
```bash
flutter test test/post_card_widget_test.dart
```

### Coverage
```bash
flutter test --coverage
```

## Dependencies

- **Firebase**: firebase_core, firebase_auth, cloud_firestore
- **State Management**: flutter_bloc, bloc
- **Image Handling**: image_picker, cached_network_image
- **Networking**: dio, http
- **Utilities**: equatable, get_it, uuid
- **Testing**: mockito, bloc_test

## Quy trình Phát triển

### 1. Domain Layer (Business Logic)
- Định nghĩa entities
- Tạo repository interfaces
- Viết use cases

### 2. Data Layer (Data Sources)
- Tạo data sources (Firebase, Cloudinary)
- Tạo models
- Implement repositories

### 3. Presentation Layer (UI)
- Tạo BLoCs
- Tạo pages
- Tạo widgets

### 4. Testing
- Unit tests cho entities và models
- Unit tests cho use cases
- Widget tests cho UI components

## Luồng Ứng dụng

```
1. User → Login/Sign Up
   ↓
2. Authentication (Firebase Auth)
   ↓
3. Home Page (Danh sách ảnh)
   ↓
4. User có thể:
   - Xem danh sách ảnh (real-time từ Firestore)
   - Tạo bài đăng mới (Upload ảnh lên Cloudinary)
   - Like/Unlike bài đăng
   - Đăng xuất
```

## Tính năng Nâng cao (Có thể thêm)

- [ ] Caching ảnh
- [ ] Pagination
- [ ] Search/Filter
- [ ] Comments
- [ ] Followers/Following
- [ ] Notifications
- [ ] Dark mode
- [ ] Multiple image upload
- [ ] Image filters
- [ ] Stories

## Troubleshooting

### Firebase Connection Error
- Kiểm tra Internet connection
- Verify Firebase credentials
- Check Firestore rules

### Cloudinary Upload Error
- Verify Cloud Name
- Check Upload Preset
- Ensure image format is supported

### Image Loading Error
- Check image URL
- Verify network connectivity
- Clear cache

## Lệnh Hữu ích

```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Generate mocks (nếu dùng mockito)
flutter pub run build_runner build

# Analyze code
flutter analyze

# Format code
dart format lib/ test/

# Run app in debug mode
flutter run

# Run app in release mode
flutter run --release

# Run specific device
flutter run -d <device_id>
```

## Tài liệu Tham khảo

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Cloudinary Documentation](https://cloudinary.com/documentation)
- [BLoC Pattern](https://bloclibrary.dev/)
- [Clean Architecture](https://resocoder.com/flutter-clean-architecture)

## Giấy Phép

MIT License

## Tác Giả

Dự án Flutter Learning Project

---

**Lưu ý**: Đây là dự án học tập. Hãy đảm bảo thay đổi các giá trị placeholder (API keys, URLs) với giá trị thực của bạn trước khi deploy.
