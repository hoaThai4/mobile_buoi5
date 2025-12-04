import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:photo_social_app/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signUp(String email, String password, String username);
  Future<UserModel> signIn(String email, String password);
  Future<void> signOut();
  Future<UserModel?> getCurrentUser();
  Stream<UserModel?> authStateChanges();
  Future<UserModel> updateUserProfile(String userId, String username, String bio, String? avatarUrl);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({
    required this.firebaseAuth,
    required this.firestore,
  });

  @override
  Stream<UserModel?> authStateChanges() {
    return firebaseAuth.authStateChanges().asyncMap((user) async {
      try {
        if (user == null) return null;
        final userDoc = await firestore.collection('users').doc(user.uid).get();
        if (userDoc.exists && userDoc.data() != null) {
          return UserModel.fromJson(userDoc.data()!);
        }
        return null;
      } catch (e) {
        print('Error in authStateChanges: $e');
        return null;
      }
    });
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = firebaseAuth.currentUser;
      if (user == null) return null;
      final userDoc = await firestore.collection('users').doc(user.uid).get();
      if (userDoc.exists && userDoc.data() != null) {
        return UserModel.fromJson(userDoc.data()!);
      }
      return null;
    } catch (e) {
      print('Error in getCurrentUser: $e');
      return null;
    }
  }

  @override
  Future<UserModel> signIn(String email, String password) async {
    try {
      final userCredential = await firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (userCredential.user == null) {
        throw Exception('SignIn failed: User is null');
      }
      
      final userDoc = await firestore.collection('users').doc(userCredential.user!.uid).get();
      
      if (userDoc.exists && userDoc.data() != null) {
        return UserModel.fromJson(userDoc.data()!);
      }
      
      // If user doc doesn't exist, create it
      final userModel = UserModel(
        id: userCredential.user!.uid,
        email: email,
        username: email.split('@')[0],
        createdAt: DateTime.now(),
      );
      
      await firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toJson());
      
      return userModel;
    } on FirebaseAuthException catch (e) {
      throw Exception('SignIn failed: ${e.code} - ${e.message}');
    } catch (e) {
      print('SignIn error details: $e');
      throw Exception('SignIn error: ${e.toString()}');
    }
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }

  @override
  Future<UserModel> updateUserProfile(
    String userId,
    String username,
    String bio,
    String? avatarUrl,
  ) async {
    try {
      // Use current Firebase user ID if provided userId is empty
      final finalUserId = userId.isEmpty 
          ? firebaseAuth.currentUser?.uid 
          : userId;
      
      if (finalUserId == null || finalUserId.isEmpty) {
        throw Exception('User ID is empty. User must be authenticated.');
      }

      final updateData = {
        'username': username,
        'bio': bio,
        if (avatarUrl != null) 'avatarUrl': avatarUrl,
      };

      await firestore.collection('users').doc(finalUserId).update(updateData);

      final userDoc = await firestore.collection('users').doc(finalUserId).get();
      if (userDoc.exists && userDoc.data() != null) {
        return UserModel.fromJson(userDoc.data()!);
      }

      throw Exception('Failed to fetch updated user data');
    } catch (e) {
      print('Update profile error: $e');
      throw Exception('Update profile error: ${e.toString()}');
    }
  }

  @override
  Future<UserModel> signUp(String email, String password, String username) async {
    try {
      final userCredential = await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      if (userCredential.user == null) {
        throw Exception('SignUp failed: User is null');
      }
      
      final userModel = UserModel(
        id: userCredential.user!.uid,
        email: email,
        username: username,
        createdAt: DateTime.now(),
      );

      await firestore
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(userModel.toJson());

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw Exception('SignUp failed: ${e.code} - ${e.message}');
    } catch (e) {
      print('SignUp error details: $e');
      throw Exception('SignUp error: ${e.toString()}');
    }
  }
}
