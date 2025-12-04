# 🔐 Firebase reCAPTCHA Authentication - Fix Guide

## 📌 **Vấn Đề:**
```
I/FirebaseAuth: Logging in as tu@gmail.com with empty reCAPTCHA token
W/System: Ignoring header X-Firebase-Locale because its value was null
```

---

## 🎯 **Nguyên Nhân:**

1. Firebase yêu cầu xác thực thiết bị (App Verification)
2. SHA-1 fingerprint của app chưa được đăng ký trên Firebase Console
3. reCAPTCHA Enterprise chưa được kích hoạt cho development

---

## ✅ **Fix Đã Áp Dụng (Automatic):**

### ✔️ Đã sửa `lib/main.dart`:
```dart
// Disable app verification for development/testing
FirebaseAuth.instance.setSettings(
  appVerificationDisabledForTesting: true,
);
```

Đoạn code này sẽ:
- ✅ Tắt yêu cầu reCAPTCHA khi testing
- ✅ Loại bỏ warning "empty reCAPTCHA token"
- ✅ Cho phép sign in bình thường

---

## 🚀 **Bước Tiếp Theo (Manual - Bắt Buộc):**

### **Bước 1: Lấy SHA-1 Fingerprint**

**Trên Windows CMD:**
```cmd
cd android
gradlew.bat signingReport
```

**Output sẽ hiện:**
```
SHA1: AB:CD:EF:12:34:56:78:90:AB:CD:EF:12:34:56:78:90:AB:CD:EF:12
```

Copy **SHA1** (không cần `:`)

---

### **Bước 2: Update Firebase Console**

1. Truy cập: https://console.firebase.google.com/
2. Chọn project: **flutter-app-tutorial-f9252**
3. Click **⚙️ Settings** (góc trên trái)
4. Tab **Project settings**
5. Scroll xuống → **Your apps** section
6. Tìm Android app → **photo_social_app**
7. Click app name → **Fingerprints** section
8. Click **Add fingerprint**
9. Paste SHA-1 (từ bước 1)
10. Click **Save**

---

### **Bước 3: Rebuild & Test**

**Clean & rebuild:**
```bash
flutter clean
flutter pub get
flutter run
```

**Test sign in với:**
- Email: `tu@gmail.com`
- Password: `your_password`

---

## 📊 **Sau Fix:**

| Trước | Sau |
|-------|-----|
| ❌ Empty reCAPTCHA token | ✅ Sign in thành công |
| ❌ Warning X-Firebase-Locale | ✅ Không có warning |
| ❌ User không lưu được | ✅ User lưu vào Firestore |

---

## ⚠️ **Important for Production:**

```dart
// Development/Testing: FALSE
appVerificationDisabledForTesting: true,  // ✅ Development

// Production: Comment out or set to FALSE
// appVerificationDisabledForTesting: false,  // ❌ Production
```

Trước khi release, **PHẢI** tắt flag này!

---

## 🔍 **Kiểm tra:**

**1. Check logcat không còn warning:**
```
adb logcat | grep -i recaptcha
# Không nên hiện gì
```

**2. Check user được tạo trong Firestore:**
- Firebase Console → Firestore → **users** collection
- Nên thấy document với ID = Firebase UID

**3. Check Authentication:**
- Firebase Console → **Authentication** → **Users**
- Nên thấy user `tu@gmail.com` listed

---

## 💡 **Troubleshooting:**

### Nếu vẫn gặp lỗi:

**1. Clean build:**
```bash
flutter clean
rm -rf build/
```

**2. Kiểm tra package name match:**
- `android/app/build.gradle.kts`: `com.example.photo_social_app`
- `google-services.json`: `package_name: "com.example.photo_social_app"`

**3. Regenerate `google-services.json`:**
- Vào Firebase Console → Project Settings
- Download lại `google-services.json`
- Replace file trong `android/app/`

---

## 📞 **Reference:**

- Firebase Docs: https://firebase.google.com/docs/auth/android/start
- Troubleshooting: https://firebase.google.com/support/troubleshooter/auth

---

**Status:** ✅ Partially Fixed (Automatic) + Manual Steps Required
