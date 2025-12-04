# API Integration & Firestore Rules

## Firebase Firestore Security Rules

Cấu hình quy tắc bảo mật cho Firestore trong Firebase Console:

### Rules cho Production

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Allow read/write to users collection
    match /users/{userId} {
      allow read: if request.auth.uid != null;
      allow create: if request.auth.uid == userId;
      allow update, delete: if request.auth.uid == userId;
      
      match /{document=**} {
        allow read: if request.auth.uid != null;
        allow write: if request.auth.uid == userId;
      }
    }
    
    // Allow read/write to posts collection
    match /posts/{postId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null;
      allow update: if request.auth.uid == resource.data.userId;
      allow delete: if request.auth.uid == resource.data.userId;
    }
  }
}
```

### Detailed Permissions Explanation

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    
    // Function to check if user is authenticated
    function isAuthenticated() {
      return request.auth != null;
    }
    
    // Function to check if user owns the resource
    function isOwner(userId) {
      return request.auth.uid == userId;
    }
    
    // Users Collection
    match /users/{userId} {
      // Anyone can read user profiles
      allow read: if isAuthenticated();
      
      // Only user can create their own profile
      allow create: if isOwner(userId) && 
                       request.resource.data.keys().hasAll(['email', 'username']);
      
      // Only user can update their own profile
      allow update: if isOwner(userId);
      
      // Only user can delete their own profile
      allow delete: if isOwner(userId);
    }
    
    // Posts Collection
    match /posts/{postId} {
      // Authenticated users can read all posts
      allow read: if isAuthenticated();
      
      // Authenticated users can create posts
      allow create: if isAuthenticated() && 
                       request.resource.data.keys().hasAll(['userId', 'username', 'imageUrl', 'description', 'createdAt']);
      
      // Only post owner can update
      allow update: if isOwner(resource.data.userId);
      
      // Only post owner can delete
      allow delete: if isOwner(resource.data.userId);
    }
  }
}
```

## Firebase Realtime Database (Alternative)

Nếu sử dụng Realtime Database thay vì Firestore:

```json
{
  "rules": {
    "users": {
      "$uid": {
        ".read": "auth != null",
        ".write": "auth.uid == $uid",
        ".validate": "newData.hasChildren(['email', 'username'])"
      }
    },
    "posts": {
      "$postId": {
        ".read": "auth != null",
        ".write": "auth != null",
        ".validate": "newData.hasChildren(['userId', 'username', 'imageUrl'])",
        "userId": {
          ".validate": "newData.val() == auth.uid"
        }
      }
    }
  }
}
```

## Cloudinary API Configuration

### Environment Variables (.env)

```env
# Cloudinary Configuration
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_UPLOAD_PRESET=photo_social_app
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret

# Firebase Configuration
FIREBASE_PROJECT_ID=your_project_id
FIREBASE_API_KEY=your_firebase_api_key
```

### Cloudinary Upload Configuration

```dart
// lib/config/cloudinary_config.dart

class CloudinaryConfig {
  static const String cloudName = 'your_cloud_name';
  static const String uploadPreset = 'photo_social_app';
  static const String uploadUrl = 'https://api.cloudinary.com/v1_1/$cloudName/image/upload';
  
  // Transformation presets
  static const Map<String, dynamic> imageOptimization = {
    'quality': 'auto:best',
    'fetch_format': 'auto',
    'width': 1200,
    'crop': 'limit',
  };
  
  static const Map<String, dynamic> thumbnailTransform = {
    'width': 300,
    'height': 300,
    'crop': 'thumb',
    'gravity': 'face',
  };
}
```

## API Error Handling

### Custom Exception Classes

```dart
// lib/core/exceptions/exceptions.dart

class APIException implements Exception {
  final String message;
  final int? statusCode;
  
  APIException({
    required this.message,
    this.statusCode,
  });
  
  @override
  String toString() => message;
}

class FirebaseException extends APIException {
  FirebaseException({required String message})
      : super(message: 'Firebase Error: $message');
}

class CloudinaryException extends APIException {
  CloudinaryException({required String message})
      : super(message: 'Cloudinary Error: $message');
}

class NetworkException extends APIException {
  NetworkException({required String message})
      : super(message: 'Network Error: $message');
}
```

### Error Handling in Data Sources

```dart
// Error handling example in post_remote_datasource.dart

Future<String> _uploadToCloudinary(File imageFile) async {
  try {
    if (!await imageFile.exists()) {
      throw CloudinaryException(message: 'Image file not found');
    }
    
    final fileSize = await imageFile.length();
    if (fileSize > 100 * 1024 * 1024) { // 100MB limit
      throw CloudinaryException(message: 'File size exceeds 100MB limit');
    }

    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        imageFile.path,
        filename: imageFile.path.split('/').last,
      ),
      'upload_preset': cloudinaryPreset,
    });

    final response = await dio.post(
      cloudinaryUrl,
      data: formData,
      options: Options(
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 30),
      ),
    );

    if (response.statusCode == 200) {
      return response.data['secure_url'] ?? response.data['url'];
    } else {
      throw CloudinaryException(
        message: 'Upload failed: ${response.statusMessage}',
      );
    }
  } on DioException catch (e) {
    throw NetworkException(
      message: e.message ?? 'Unknown network error',
    );
  } catch (e) {
    throw CloudinaryException(message: e.toString());
  }
}
```

## Firebase Authentication Flow

### Sign Up Flow

```dart
// Domain/UseCases/sign_up_usecase.dart
class SignUpUseCase {
  final AuthRepository repository;
  
  SignUpUseCase(this.repository);
  
  Future<UserEntity> call(String email, String password, String username) async {
    // 1. Validate inputs
    if (email.isEmpty || password.isEmpty || username.isEmpty) {
      throw Exception('All fields are required');
    }
    
    if (password.length < 6) {
      throw Exception('Password must be at least 6 characters');
    }
    
    // 2. Call repository
    return await repository.signUp(email, password, username);
  }
}
```

### Sign In Flow

```dart
class SignInUseCase {
  final AuthRepository repository;
  
  SignInUseCase(this.repository);
  
  Future<UserEntity> call(String email, String password) async {
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password required');
    }
    
    return await repository.signIn(email, password);
  }
}
```

## Real-time Data Listening

### Watch Posts with Error Handling

```dart
Stream<List<PostEntity>> watchAllPosts() {
  try {
    return firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .limit(50) // Limit to recent 50 posts
        .snapshots()
        .handleError((error) {
          print('Stream error: $error');
          throw Exception('Failed to load posts: $error');
        })
        .map((snapshot) => snapshot.docs
            .map((doc) => PostModel.fromJson(doc.data()))
            .toList());
  } catch (e) {
    return Stream.error(Exception('Error setting up posts listener: $e'));
  }
}
```

## Pagination Implementation

```dart
class PostPaginationRepository {
  static const pageSize = 10;
  
  DocumentSnapshot? _lastDocument;
  
  Future<List<PostEntity>> getNextPage(PostRepository repository) async {
    Query query = FirebaseFirestore.instance
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .limit(pageSize);
    
    if (_lastDocument != null) {
      query = query.startAfterDocument(_lastDocument);
    }
    
    final snapshot = await query.get();
    
    if (snapshot.docs.isNotEmpty) {
      _lastDocument = snapshot.docs.last;
    }
    
    return snapshot.docs
        .map((doc) => PostModel.fromJson(doc.data() as Map<String, dynamic>))
        .map((model) => PostEntity(
          id: model.id,
          userId: model.userId,
          username: model.username,
          imageUrl: model.imageUrl,
          description: model.description,
          createdAt: model.createdAt,
          likes: model.likes,
        ))
        .toList();
  }
  
  void reset() {
    _lastDocument = null;
  }
}
```

## Offline Support

```dart
class OfflineSyncService {
  final FirebaseFirestore firestore;
  
  Future<void> enableOfflineSupport() async {
    await firestore.enableNetwork();
    
    // Enable persistence (available locally for reads)
    await firestore.disableNetwork();
    
    // Re-enable when connection is back
    firestore.waitForPendingWrites().then((_) {
      firestore.enableNetwork();
    });
  }
  
  Stream<bool> connectionStatus() {
    return checkConnectivity().asStream();
  }
}
```

## Rate Limiting

```dart
class RateLimiter {
  final Duration duration;
  DateTime? _lastCallTime;
  
  RateLimiter({required this.duration});
  
  bool canCall() {
    final now = DateTime.now();
    
    if (_lastCallTime == null ||
        now.difference(_lastCallTime!).inMilliseconds > duration.inMilliseconds) {
      _lastCallTime = now;
      return true;
    }
    
    return false;
  }
  
  Future<void> waitUntilCanCall() async {
    while (!canCall()) {
      await Future.delayed(Duration(milliseconds: 100));
    }
  }
}
```

## Monitoring & Logging

```dart
class APILogger {
  static void logRequest(String method, String url, Map<String, dynamic>? data) {
    print('[${DateTime.now().toIso8601String()}] $method $url');
    if (data != null) {
      print('Data: ${jsonEncode(data)}');
    }
  }
  
  static void logResponse(int statusCode, String url, dynamic response) {
    print('[${DateTime.now().toIso8601String()}] Response: $statusCode');
    print('URL: $url');
    print('Response: ${jsonEncode(response)}');
  }
  
  static void logError(String url, dynamic error, StackTrace stackTrace) {
    print('[ERROR] $url');
    print('Error: $error');
    print('Stack trace: $stackTrace');
  }
}
```

---

Các tài liệu này cung cấp đầy đủ hướng dẫn về API integration cho Photo Social App.
