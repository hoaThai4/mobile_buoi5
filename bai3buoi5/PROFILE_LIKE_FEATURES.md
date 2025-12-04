# 🎨 Tính Năng Profile & Like Button - Hướng Dẫn Hoàn Tất

## ✅ **Đã Thêm:**

### 1. **Profile Page** (`profile_page.dart`)
- ✔️ Chỉnh hồ sơ người dùng
- ✔️ Upload avatar từ thư viện hình ảnh
- ✔️ Chỉnh sửa username
- ✔️ Chỉnh sửa bio (150 ký tự)
- ✔️ Upload lên Cloudinary

### 2. **Like Button** (`post_card.dart`)
- ✔️ Nút tim có thể click
- ✔️ Hiệu ứng thay đổi khi click
- ✔️ Hiển thị số lượt thích
- ✔️ State quản lý like locally

### 3. **User Avatar & Avatar Display**
- ✔️ Hiển thị avatar trên post card
- ✔️ Fallback letter nếu không có avatar
- ✔️ Hình ảnh lấy từ Cloudinary

---

## 📝 **Cấu Trúc Thay Đổi:**

### **Entities Updated:**

**`UserEntity`** - Thêm trường:
```dart
final String? avatarUrl;  // URL avatar từ Cloudinary
final String? bio;         // Bio cá nhân
```

**`PostEntity`** - Thêm trường:
```dart
final String? userAvatarUrl;  // Avatar của người post
final List<String> likedBy;   // Danh sách UID người like
```

### **Models Updated:**

**`UserModel`** + **`PostModel`** - Sync với entities

---

## 🚀 **Bước Tiếp Theo - Cần Làm:**

### **1. Setup Cloudinary Config**

Mở `service_locator.dart` thêm Cloudinary initialization:

```dart
void setupServiceLocator() {
  // ... existing code ...
  
  // Setup Cloudinary
  CloudinaryContext.setConfig(
    cloudName: 'YOUR_CLOUD_NAME',  // Lấy từ Cloudinary dashboard
    apiKey: 'YOUR_API_KEY',
  );
}
```

📍 Lấy từ: https://cloudinary.com/console/settings/api-keys

---

### **2. Update Firebase Firestore Rules**

Cho phép update user profile:

```json
{
  "rules": {
    "users": {
      "{uid}": {
        ".read": true,
        ".write": "request.auth.uid == uid"
      }
    },
    "posts": {
      "{postId}": {
        ".read": true,
        ".write": "request.auth.uid == root.child('posts').child(postId).child('userId').val()"
      }
    }
  }
}
```

---

### **3. Implement Like Feature (Backend)**

Thêm vào `post_remote_datasource.dart`:

```dart
Future<void> likePost(String postId, String userId) async {
  try {
    final postRef = firestore.collection('posts').doc(postId);
    await postRef.update({
      'likedBy': FieldValue.arrayUnion([userId]),
      'likes': FieldValue.increment(1),
    });
  } catch (e) {
    throw Exception('Like failed: $e');
  }
}

Future<void> unlikePost(String postId, String userId) async {
  try {
    final postRef = firestore.collection('posts').doc(postId);
    await postRef.update({
      'likedBy': FieldValue.arrayRemove([userId]),
      'likes': FieldValue.increment(-1),
    });
  } catch (e) {
    throw Exception('Unlike failed: $e');
  }
}
```

---

### **4. Implement Save Profile (Backend)**

Thêm vào `auth_remote_datasource.dart`:

```dart
Future<void> updateUserProfile({
  required String userId,
  required String username,
  required String? avatarUrl,
  required String? bio,
}) async {
  try {
    await firestore.collection('users').doc(userId).update({
      'username': username,
      'avatarUrl': avatarUrl,
      'bio': bio,
    });
  } catch (e) {
    throw Exception('Update profile failed: $e');
  }
}
```

---

### **5. Create Use Cases**

Tạo files:
- `update_user_profile_usecase.dart`
- `like_post_usecase.dart`
- `unlike_post_usecase.dart`

---

### **6. Add Events & States**

**AuthEvents:**
```dart
class UpdateProfileRequested extends AuthEvent {
  final String username;
  final String? avatarUrl;
  final String? bio;
  
  const UpdateProfileRequested({
    required this.username,
    this.avatarUrl,
    this.bio,
  });
}
```

**PostEvents:**
```dart
class LikePostRequested extends PostEvent {
  final String postId;
  
  const LikePostRequested(this.postId);
}

class UnlikePostRequested extends PostEvent {
  final String postId;
  
  const UnlikePostRequested(this.postId);
}
```

---

## 🎯 **Flow Sử Dụng:**

### **Profile Update:**
1. User click nút profile (person icon)
2. Vào ProfilePage
3. Upload avatar (optional)
4. Chỉnh username, bio
5. Click "Save Profile"
6. Data save lên Firebase

### **Like Post:**
1. User xem post trên HomePage
2. Click nút tim
3. Gọi LikePostRequested event
4. Backend cập nhật `likedBy[]` và `likes++`
5. UI reload với dữ liệu mới

---

## 📱 **UI Preview:**

### **Profile Page:**
```
┌─────────────────────────┐
│  Edit Profile           │
├─────────────────────────┤
│      [Avatar] 📷         │
│                          │
│ Email: tu@gmail.com    │
│ Username: [tu________] │
│ Bio: [Bio text_____]   │
│                          │
│   [Save Profile]         │
└─────────────────────────┘
```

### **Post Card:**
```
┌─────────────────────────┐
│ [Avatar] Tu    2h ago   │
├─────────────────────────┤
│   [Post Image]          │
├─────────────────────────┤
│ ❤️ 45 likes             │
│                          │
│ Tu: Beautiful sunset...  │
└─────────────────────────┘
```

---

## ⚙️ **Dependencies Cần:**

```yaml
# Đã có:
image_picker: ^1.0.0
cloudinary_flutter: ^1.0.0
```

---

## ✅ **Checklist:**

- [ ] Setup Cloudinary config
- [ ] Update Firestore rules
- [ ] Implement backend like/unlike
- [ ] Implement backend profile update
- [ ] Create use cases
- [ ] Add events & states
- [ ] Update BLoC handlers
- [ ] Test profile update flow
- [ ] Test like/unlike flow
- [ ] Test avatar upload

---

**Status:** 🔵 Frontend Ready - Chờ Backend Implementation
