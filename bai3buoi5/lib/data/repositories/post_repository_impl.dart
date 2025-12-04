import 'dart:io';
import 'package:photo_social_app/data/datasources/post_remote_datasource.dart';
import 'package:photo_social_app/domain/entities/post_entity.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remoteDataSource;

  PostRepositoryImpl({required this.remoteDataSource});

  @override
  Future<PostEntity> createPost(
    String userId,
    String username,
    String description,
    File imageFile, [
    String? userAvatarUrl,
  ]) async {
    final postModel = await remoteDataSource.createPost(
      userId,
      username,
      description,
      imageFile,
      userAvatarUrl,
    );
    return PostEntity(
      id: postModel.id,
      userId: postModel.userId,
      username: postModel.username,
      userAvatarUrl: postModel.userAvatarUrl,
      imageUrl: postModel.imageUrl,
      description: postModel.description,
      createdAt: postModel.createdAt,
      likes: postModel.likes,
      likedBy: postModel.likedBy,
    );
  }

  @override
  Future<void> deletePost(String postId, String userId) {
    return remoteDataSource.deletePost(postId, userId);
  }

  @override
  Future<void> updatePostDescription(
      String postId, String description, String userId) {
    return remoteDataSource.updatePostDescription(postId, description, userId);
  }

  @override
  Future<List<PostEntity>> getAllPosts() async {
    final postModels = await remoteDataSource.getAllPosts();
    return postModels
        .map((postModel) => PostEntity(
              id: postModel.id,
              userId: postModel.userId,
              username: postModel.username,
              userAvatarUrl: postModel.userAvatarUrl,
              imageUrl: postModel.imageUrl,
              description: postModel.description,
              createdAt: postModel.createdAt,
              likes: postModel.likes,
              likedBy: postModel.likedBy,
            ))
        .toList();
  }

  @override
  Future<List<PostEntity>> getUserPosts(String userId) async {
    final postModels = await remoteDataSource.getUserPosts(userId);
    return postModels
        .map((postModel) => PostEntity(
              id: postModel.id,
              userId: postModel.userId,
              username: postModel.username,
              userAvatarUrl: postModel.userAvatarUrl,
              imageUrl: postModel.imageUrl,
              description: postModel.description,
              createdAt: postModel.createdAt,
              likes: postModel.likes,
              likedBy: postModel.likedBy,
            ))
        .toList();
  }

  @override
  Future<void> likePost(String postId, String userId) {
    return remoteDataSource.likePost(postId, userId);
  }

  @override
  Future<void> unlikePost(String postId, String userId) {
    return remoteDataSource.unlikePost(postId, userId);
  }

  @override
  Stream<List<PostEntity>> watchAllPosts() {
    return remoteDataSource.watchAllPosts().map((postModels) => postModels
        .map((postModel) => PostEntity(
              id: postModel.id,
              userId: postModel.userId,
              username: postModel.username,
              userAvatarUrl: postModel.userAvatarUrl,
              imageUrl: postModel.imageUrl,
              description: postModel.description,
              createdAt: postModel.createdAt,
              likes: postModel.likes,
              likedBy: postModel.likedBy,
            ))
        .toList());
  }
}
