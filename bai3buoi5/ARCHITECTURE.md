# Photo Social App - Project Structure & Architecture

## 📁 Cấu trúc Thư mục Đầy đủ

```
photo_social_app/
├── lib/
│   ├── main.dart                          # Entry point
│   ├── firebase_options.dart              # Firebase configuration
│   ├── service_locator.dart               # Dependency injection setup
│   │
│   ├── data/
│   │   ├── datasources/
│   │   │   ├── auth_remote_datasource.dart      # Firebase Auth
│   │   │   └── post_remote_datasource.dart      # Firestore + Cloudinary
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   └── post_model.dart
│   │   └── repositories/
│   │       ├── auth_repository_impl.dart
│   │       └── post_repository_impl.dart
│   │
│   ├── domain/
│   │   ├── entities/
│   │   │   ├── user_entity.dart
│   │   │   └── post_entity.dart
│   │   ├── repositories/
│   │   │   ├── auth_repository.dart       # Abstract
│   │   │   └── post_repository.dart       # Abstract
│   │   └── usecases/
│   │       ├── sign_up_usecase.dart
│   │       ├── sign_in_usecase.dart
│   │       ├── sign_out_usecase.dart
│   │       ├── create_post_usecase.dart
│   │       ├── get_all_posts_usecase.dart
│   │       └── watch_all_posts_usecase.dart
│   │
│   └── presentation/
│       ├── bloc/
│       │   ├── auth_bloc.dart
│       │   ├── auth_event.dart
│       │   ├── auth_state.dart
│       │   ├── post_bloc.dart
│       │   ├── post_event.dart
│       │   └── post_state.dart
│       ├── pages/
│       │   ├── login_page.dart
│       │   ├── signup_page.dart
│       │   ├── home_page.dart
│       │   └── create_post_page.dart
│       └── widgets/
│           └── post_card.dart
│
├── test/
│   ├── post_entity_test.dart              # Unit test
│   ├── post_model_test.dart               # Unit test
│   ├── create_post_usecase_test.dart      # Unit test
│   └── post_card_widget_test.dart         # Widget test
│
├── pubspec.yaml
├── README.md
├── CLOUDINARY_SETUP.md
├── PLATFORM_SETUP.md
└── API_INTEGRATION.md
```

## 🏗️ Clean Architecture Flow

### 1. User Interaction
```
UI (Pages) 
    ↓
BLoC (Events)
    ↓
```

### 2. Business Logic
```
UseCase
    ↓
Repository (Interface)
    ↓
Repository Implementation
    ↓
```

### 3. Data Layer
```
Remote DataSource
    ↓
Firebase / Cloudinary
    ↓
Model ↔ Entity Conversion
```

## 📊 Data Flow Diagram

### Sign Up Flow
```
SignUpPage 
    ↓ (Form Input)
AuthBloc (AuthSignUpRequested)
    ↓ (Event)
SignUpUseCase
    ↓
AuthRepository (call signUp)
    ↓
AuthRemoteDataSource
    ↓
Firebase Auth + Firestore
    ↓ (Response)
UserModel → UserEntity
    ↓
AuthBloc (AuthSuccessState)
    ↓ (State)
HomePage
```

### Create Post Flow
```
CreatePostPage
    ↓ (Image + Description)
PostBloc (CreatePostRequested)
    ↓
CreatePostUseCase
    ↓
PostRepository (call createPost)
    ↓
PostRemoteDataSource
    ↓ 
Image Upload → Cloudinary ← Get URL
Data Save → Firestore
    ↓
PostModel → PostEntity
    ↓
PostBloc (PostCreatedState)
    ↓
HomePage (List Updated)
```

### Watch Posts Flow
```
HomePage (initState)
    ↓
PostBloc (WatchPostsRequested)
    ↓
WatchAllPostsUseCase
    ↓
PostRepository (watchAllPosts)
    ↓
PostRemoteDataSource
    ↓
Firestore Snapshot Stream
    ↓ (Real-time updates)
PostModel → PostEntity
    ↓
PostBloc (PostsLoadedState)
    ↓
GridView/ListView Updated
```

## 🔐 Authentication States

```
AuthInitialState
    ↓
AuthLoadingState (during login/signup)
    ↓
├─→ AuthSuccessState (success)
│       ↓
│   AuthAuthenticatedState
│       ↓
│   HomePage
│
└─→ AuthFailureState (error)
        ↓
    Show Error Message
        ↓
    Retry
```

## 📱 Post Management States

```
PostInitialState
    ↓
PostLoadingState
    ↓
├─→ PostsLoadedState (list loaded)
│       ↓
│   HomePage displays GridView
│
├─→ PostCreatedState (post created)
│       ↓
│   Navigate back to home
│
├─→ PostLikedState / PostUnlikedState
│       ↓
│   Update likes count
│
└─→ PostFailureState (error)
        ↓
    Show SnackBar error
```

## 🗂️ Layer Responsibilities

### Data Layer (lib/data/)
- **Purpose**: Các toán tử logic lấy dữ liệu từ các nguồn khác nhau
- **Converts**: External data → Internal models
- **Handles**: API calls, Firebase, Firestore, Cloudinary
- **Files**:
  - `datasources/`: Giao tiếp với APIs bên ngoài
  - `models/`: DTO (Data Transfer Objects)
  - `repositories/`: Implement repository interfaces

### Domain Layer (lib/domain/)
- **Purpose**: Bussiness logic độc lập với framework
- **Pure Dart**: Không phụ thuộc vào Flutter
- **Defines**: Entities, interfaces, use cases
- **Files**:
  - `entities/`: Pure domain objects
  - `repositories/`: Abstract interfaces
  - `usecases/`: Business logic

### Presentation Layer (lib/presentation/)
- **Purpose**: UI và state management
- **Handles**: User interaction, display logic
- **Uses**: BLoC for state management
- **Files**:
  - `bloc/`: BLoC classes, events, states
  - `pages/`: Full page screens
  - `widgets/`: Reusable UI components

## 🔄 Dependency Injection

### Service Locator Setup (lib/service_locator.dart)

```
External Services (Firebase, Dio)
    ↓
Data Sources (Auth, Post)
    ↓
Repositories (Auth, Post)
    ↓
Use Cases (Sign Up, Create Post, etc.)
    ↓
BLoCs (Auth, Post)
    ↓
Application Ready
```

## 📚 Models vs Entities

### Entity (Domain)
- Pure business objects
- No framework dependencies
- Immutable (Equatable)

### Model (Data)
- DTOs for API communication
- Maps to/from JSON
- Extends Equatable
- Convert to Entity at repository layer

## 🧪 Testing Strategy

### Unit Tests
```
Entity Tests
    ↓ Validate entity creation and properties
Model Tests
    ↓ Test JSON serialization/deserialization
Use Case Tests
    ↓ Mock repositories, test business logic
```

### Widget Tests
```
Widget Tests
    ↓ Test UI components with mock data
    ↓ Verify user interactions
    ↓ Check text/icons display
```

### Integration Tests (Future)
```
Integration Tests
    ↓ End-to-end flow testing
    ↓ Test with real Firebase/Cloudinary (staging)
```

## 🔗 Key Dependencies

### State Management
- `flutter_bloc`: BLoC pattern
- `bloc`: Core BLoC library

### Firebase
- `firebase_core`: Firebase initialization
- `firebase_auth`: Authentication
- `cloud_firestore`: Database

### Image Handling
- `image_picker`: Select images
- `cached_network_image`: Cache images
- `dio`: HTTP client (for Cloudinary)

### Utilities
- `equatable`: Value equality
- `get_it`: Service locator
- `uuid`: Generate unique IDs

## 📋 Workflow Summary

### Development Workflow
```
1. Define entity in Domain
2. Create model in Data
3. Create use case in Domain
4. Implement data source in Data
5. Implement repository in Data
6. Create BLoC events/states in Presentation
7. Implement BLoC logic in Presentation
8. Create pages/widgets in Presentation
9. Write tests
10. Integrate with main.dart
```

### Code Organization Principles
- **Single Responsibility**: Each class has one reason to change
- **Dependency Inversion**: Depend on abstractions, not concrete implementations
- **DRY**: Don't repeat yourself
- **SOLID**: Follow SOLID principles

## 🚀 Performance Optimization

### Current Implementations
- Cached network images
- Stream-based real-time updates
- Pagination-ready structure
- Image optimization via Cloudinary

### Future Optimizations
- Implement proper pagination
- Add offline support
- Image caching with hive
- BLoC freezed for immutability
- Code generation for models

## 📝 Best Practices Applied

✅ Clean Architecture
✅ BLoC Pattern
✅ Dependency Injection
✅ Error Handling
✅ Real-time Updates (Streams)
✅ Unit Testing
✅ Widget Testing
✅ Documentation
✅ Code Organization
✅ SOLID Principles

---

Dự án này là một ví dụ hoàn chỉnh về cách xây dựng ứng dụng Flutter production-ready với Clean Architecture!
