# 🔧 FIX: Firebase reCAPTCHA Authentication Error

## 🐛 Lỗi:
```
I/FirebaseAuth: Logging in as tu@gmail.com with empty reCAPTCHA token
W/System: Ignoring header X-Firebase-Locale because its value was null.
D/FirebaseAuth: Notifying id token listeners about user
```

---

## ✅ Giải Pháp (3 bước)

### **Bước 1: Tắt App Verification cho Development (Tạm thời)**

Trong `lib/data/datasources/auth_remote_datasource.dart`, thêm đoạn code sau trước khi sign in:

```dart
@override
Future<UserModel> signIn(String email, String password) async {
  try {
    // Tắt App Verification cho development
    await firebaseAuth.setSettings(
      appVerificationDisabledForTesting: true,
    );
    
    final userCredential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    // ... rest of code
  }
}
```

---

### **Bước 2: Lấy SHA-1 Fingerprint của App**

Chạy lệnh trong terminal (từ thư mục project):

```bash
cd android
./gradlew signingReport
```

Hoặc trên Windows:
```cmd
cd android
gradlew.bat signingReport
```

Copy **SHA-1** fingerprint (debug key).

---

### **Bước 3: Cập nhật Firebase Console**

1. Truy cập [Firebase Console](https://console.firebase.google.com/)
2. Chọn project: `flutter-app-tutorial-f9252`
3. Vào **Settings** (⚙️) → **Project Settings**
4. Tab **Your apps** → chọn app Android
5. Paste **SHA-1 fingerprint** vào phần **SHA certificate fingerprints**
6. Click **Save**

---

### **Bước 4: Enable reCAPTCHA (nếu cần)**

1. Vào **Authentication** → **Settings**
2. Tìm **reCAPTCHA Enterprise** → **Enable**
3. Hoặc dùng reCAPTCHA v2 thay thế

---

## 🚀 Cách áp dụng fix vào code:

### Option A: Fix ngay trong `auth_remote_datasource.dart`

Cập nhật method `signIn` để vô hiệu hóa App Verification khi testing:

```dart
@override
Future<UserModel> signIn(String email, String password) async {
  try {
    // Disable app verification for testing
    await firebaseAuth.setSettings(
      appVerificationDisabledForTesting: true,
    );
    
    final userCredential = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    // ... rest remains the same
  } on FirebaseAuthException catch (e) {
    throw Exception('SignIn failed: ${e.message}');
  } catch (e) {
    throw Exception('SignIn error: $e');
  }
}
```

---

### Option B: Fix toàn cục trong Firebase Initialization

Thêm vào `main.dart` sau `Firebase.initializeApp()`:

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Disable app verification for development
  FirebaseAuth.instance.setSettings(
    appVerificationDisabledForTesting: true,
  );

  setupServiceLocator();
  runApp(const MyApp());
}
```

---

## 📋 Checklist:

- [ ] Chạy `gradlew signingReport` để lấy SHA-1
- [ ] Update SHA-1 fingerprint trong Firebase Console
- [ ] Thêm `setSettings(appVerificationDisabledForTesting: true)`
- [ ] Rebuild APK: `flutter clean && flutter run`
- [ ] Test login lại

---

## 🎯 Kết Quả Mong Đợi:

Sau fix:
- ✅ Không còn warning về reCAPTCHA
- ✅ Login thành công
- ✅ User được lưu vào Firestore

---

## 📌 Ghi Chú:
- **Development**: Dùng `appVerificationDisabledForTesting: true`
- **Production**: Tắt flag này và setup reCAPTCHA Enterprise đúng cách
