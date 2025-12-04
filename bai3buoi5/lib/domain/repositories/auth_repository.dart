import 'package:photo_social_app/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signUp(String email, String password, String username);
  Future<UserEntity> signIn(String email, String password);
  Future<void> signOut();
  Future<UserEntity?> getCurrentUser();
  Stream<UserEntity?> authStateChanges();
  Future<UserEntity> updateUserProfile(String userId, String username, String bio, String? avatarUrl);
}
