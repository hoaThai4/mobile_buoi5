# Next Phase Checklist

## Pre-Testing Setup

### Emulator Storage Fix
- [ ] Clear emulator cache or factory reset
- [ ] Or use physical Android device with sufficient storage
- [ ] Verify minimum 500MB free space

### Device Setup
- [ ] Connect device via USB or launch fresh emulator
- [ ] Enable Developer Mode on device
- [ ] Install app via `flutter run`

---

## Manual Testing Checklist

### 1. Authentication Flow
- [ ] Launch app
- [ ] Attempt login with test account (tu@gmail.com / password)
- [ ] Verify login succeeds
- [ ] Check no reCAPTCHA warnings in logs
- [ ] Check no "X-Firebase-Locale" warnings

### 2. Home Page
- [ ] Verify posts display correctly
- [ ] Verify user avatars show (if set)
- [ ] Tap like button - verifies toggle works
- [ ] Verify person icon in AppBar visible

### 3. Profile Page Navigation
- [ ] Click person/profile icon in AppBar
- [ ] Verify ProfilePage loads
- [ ] Verify email shows (read-only)
- [ ] Verify username pre-filled
- [ ] Verify bio pre-filled (if exists)

### 4. Profile Editing
- [ ] Edit username field
- [ ] Edit bio field (verify 150 char limit)
- [ ] Tap camera icon for avatar
- [ ] Select image from gallery
- [ ] Verify image appears in preview

### 5. Profile Save
- [ ] Click "Save Profile" button
- [ ] Verify loading indicator shows
- [ ] Check Firestore console - document updated
- [ ] Verify success SnackBar appears
- [ ] Verify page navigates back to home

### 6. Data Persistence
- [ ] Navigate away from home page
- [ ] Return to home page
- [ ] Check user still shows updated username
- [ ] Click profile again
- [ ] Verify profile data reflects latest saves

### 7. Like Button Testing
- [ ] On any post, tap heart icon
- [ ] Verify heart turns red
- [ ] Tap again - verify heart turns gray
- [ ] Close app and reopen
- [ ] NOTE: Like state will reset (backend not yet implemented)

### 8. Error Scenarios
- [ ] Try saving with empty username - should show error
- [ ] Try saving with long bio - should enforce 150 limit
- [ ] Logout and try to edit profile - should show auth error
- [ ] Test on slow network - should show loading indicator

---

## Backend Implementation Tasks

### Avatar Upload (High Priority)
```dart
// TODO in _uploadAvatar():
1. Get image file from picker
2. Compress image (max 512x512, 85% quality)
3. Upload to Firebase Storage: users/{userId}/avatar.jpg
4. Get download URL from Storage
5. Save URL to user document in Firestore
6. Update state with new avatar URL
```

**Files to modify**:
- `lib/presentation/pages/profile_page.dart` - _uploadAvatar() method
- `lib/data/datasources/auth_remote_datasource.dart` - Handle FirebaseStorage

### Like/Unlike (Medium Priority)
```dart
// TODO: Create new use cases
// 1. LikePostUseCase
// 2. UnlikePostUseCase

// TODO: Add BLoC events
// 1. LikePostRequested
// 2. UnlikePostRequested

// TODO: Add DataSource methods
// 1. likePost(postId, userId)
// 2. unlikePost(postId, userId)

// TODO: Wire in PostCard
// 1. Call BLoC event on like button tap
// 2. Check if current user already liked
// 3. Show persisted like state
```

**Files to create/modify**:
- `lib/domain/usecases/like_post_usecase.dart` (new)
- `lib/domain/usecases/unlike_post_usecase.dart` (new)
- `lib/presentation/bloc/post_event.dart` (add events)
- `lib/presentation/bloc/post_bloc.dart` (add handlers)
- `lib/data/datasources/post_remote_datasource.dart` (add methods)
- `lib/presentation/widgets/post_card.dart` (wire events)

---

## Firestore Rules Update

### Current Rules (Production)
```javascript
// TODO: Update these rules before going to production
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users - allow read/write own document
    match /users/{userId} {
      allow read: if request.auth.uid == userId;
      allow write: if request.auth.uid == userId;
    }
    
    // Posts - allow read all, write own, like any
    match /posts/{postId} {
      allow read: if request.auth != null;
      allow create: if request.auth != null && 
                       request.resource.data.userId == request.auth.uid;
      allow update: if request.auth != null && 
                       (resource.data.userId == request.auth.uid ||
                        request.resource.data.likedBy is map);
      allow delete: if resource.data.userId == request.auth.uid;
    }
  }
}
```

---

## Testing Tasks

### Unit Tests
- [ ] Add tests for avatar upload flow
- [ ] Add tests for like/unlike operations
- [ ] Add tests for error scenarios
- [ ] Run full test suite: `flutter test`

### Integration Tests
- [ ] Create integration test for profile save
- [ ] Create integration test for like button
- [ ] Test with real Firestore emulator

### Widget Tests
- [ ] Test ProfilePage renders correctly
- [ ] Test PostCard like button animation
- [ ] Test avatar display fallback

---

## Code Review Checklist

- [ ] No unused imports (lint clean)
- [ ] No compiler errors: `flutter analyze`
- [ ] All tests passing: `flutter test`
- [ ] Code formatted: `dart format lib/`
- [ ] No TODOs left in critical code
- [ ] Comments added for complex logic
- [ ] Documentation updated

---

## Documentation Tasks

- [ ] Update README.md with new features
- [ ] Add screenshots to documentation
- [ ] Update API documentation
- [ ] Add troubleshooting guide
- [ ] Create user guide for profile editing

---

## Deployment Checklist

### Pre-Deployment
- [ ] Firebase reCAPTCHA enabled (disable dev flag)
- [ ] Firestore rules reviewed and updated
- [ ] Storage rules configured
- [ ] Error logging configured
- [ ] Analytics enabled

### Build
- [ ] Run `flutter build apk` - no errors
- [ ] Sign APK with keystore
- [ ] Verify APK size reasonable
- [ ] Test install on clean device

### Release
- [ ] Create Git tag for release
- [ ] Upload to Play Store/TestFlight
- [ ] Create release notes
- [ ] Announce to users

---

## Performance Metrics (Target)

- [ ] Profile save completes in < 2 seconds
- [ ] Like button responds in < 500ms
- [ ] Avatar loads in < 1 second
- [ ] App memory usage < 150MB
- [ ] No ANR (Application Not Responding) errors

---

## Bug Tracking

### Known Issues
- [ ] Emulator storage insufficient (workaround: use physical device)
- [ ] Avatar temporary file storage (need Cloud Storage integration)
- [ ] Like state not persisted (need Firestore integration)

### Reported Issues
- [ ] (Add issues as reported)

---

## Post-Release Tasks

- [ ] Monitor user feedback
- [ ] Track error logs
- [ ] Optimize based on usage patterns
- [ ] Plan next feature iteration

---

## Contact & References

### Files to Reference
- `PROFILE_QUICK_REFERENCE.md` - Quick start guide
- `PROFILE_SAVE_IMPLEMENTATION.md` - Technical details
- `SESSION_SUMMARY.md` - Full session overview
- `test/auth_bloc_test.dart` - Unit test examples

### Related Documentation
- Firebase Documentation: https://firebase.google.com/docs
- Cloud Firestore: https://firebase.google.com/docs/firestore
- Cloud Storage: https://firebase.google.com/docs/storage
- Flutter Bloc: https://bloclibrary.dev

---

## Sign-off

- [ ] Senior Developer Review
- [ ] QA Testing Complete
- [ ] Product Owner Approval
- [ ] Ready for Production Deployment

---

**Status**: Ready for next phase
**Last Updated**: December 1, 2024
**Estimated Time for Next Phase**: 4-6 hours
**Blocking Issues**: None (emulator storage workaround available)
