import 'dart:io';
import 'package:photo_social_app/domain/entities/post_entity.dart';

abstract class PostRepository {
  Future<PostEntity> createPost(
    String userId,
    String username,
    String description,
    File imageFile, [
    String? userAvatarUrl,
  ]);
  Future<List<PostEntity>> getAllPosts();
  Stream<List<PostEntity>> watchAllPosts();
  Future<List<PostEntity>> getUserPosts(String userId);
  Future<void> likePost(String postId, String userId);
  Future<void> unlikePost(String postId, String userId);
  Future<void> deletePost(String postId, String userId);
  Future<void> updatePostDescription(
      String postId, String description, String userId);
}
