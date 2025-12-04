import 'package:photo_social_app/domain/repositories/post_repository.dart';

class UpdatePostDescriptionUseCase {
  final PostRepository repository;

  UpdatePostDescriptionUseCase(this.repository);

  Future<void> call(String postId, String description, String userId) {
    return repository.updatePostDescription(postId, description, userId);
  }
}
