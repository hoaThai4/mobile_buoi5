import 'package:photo_social_app/data/datasources/auth_remote_datasource.dart';
import 'package:photo_social_app/domain/entities/user_entity.dart';
import 'package:photo_social_app/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Stream<UserEntity?> authStateChanges() {
    return remoteDataSource.authStateChanges().map((userModel) =>
        userModel != null
            ? UserEntity(
                id: userModel.id,
                email: userModel.email,
                username: userModel.username,
                photoUrl: userModel.photoUrl,
                avatarUrl: userModel.avatarUrl,
                bio: userModel.bio,
                createdAt: userModel.createdAt,
              )
            : null);
  }

  @override
  Future<UserEntity?> getCurrentUser() async {
    final userModel = await remoteDataSource.getCurrentUser();
    if (userModel == null) return null;
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
      username: userModel.username,
      photoUrl: userModel.photoUrl,
      avatarUrl: userModel.avatarUrl,
      bio: userModel.bio,
      createdAt: userModel.createdAt,
    );
  }

  @override
  Future<UserEntity> signIn(String email, String password) async {
    final userModel = await remoteDataSource.signIn(email, password);
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
      username: userModel.username,
      photoUrl: userModel.photoUrl,
      avatarUrl: userModel.avatarUrl,
      bio: userModel.bio,
      createdAt: userModel.createdAt,
    );
  }

  @override
  Future<void> signOut() {
    return remoteDataSource.signOut();
  }

  @override
  Future<UserEntity> signUp(String email, String password, String username) async {
    final userModel = await remoteDataSource.signUp(email, password, username);
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
      username: userModel.username,
      photoUrl: userModel.photoUrl,
      avatarUrl: userModel.avatarUrl,
      bio: userModel.bio,
      createdAt: userModel.createdAt,
    );
  }

  @override
  Future<UserEntity> updateUserProfile(String userId, String username, String bio, String? avatarUrl) async {
    final userModel = await remoteDataSource.updateUserProfile(userId, username, bio, avatarUrl);
    return UserEntity(
      id: userModel.id,
      email: userModel.email,
      username: userModel.username,
      photoUrl: userModel.photoUrl,
      avatarUrl: userModel.avatarUrl,
      bio: userModel.bio,
      createdAt: userModel.createdAt,
    );
  }
}
