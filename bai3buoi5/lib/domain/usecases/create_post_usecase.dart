import 'dart:io';
import 'package:photo_social_app/domain/entities/post_entity.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';

class CreatePostUseCase {
  final PostRepository repository;

  CreatePostUseCase(this.repository);

  Future<PostEntity> call(
    String userId,
    String username,
    String description,
    File imageFile, [
    String? userAvatarUrl,
  ]) {
    return repository.createPost(
        userId, username, description, imageFile, userAvatarUrl);
  }
}
