import 'package:photo_social_app/domain/entities/post_entity.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';

class GetAllPostsUseCase {
  final PostRepository repository;

  GetAllPostsUseCase(this.repository);

  Future<List<PostEntity>> call() {
    return repository.getAllPosts();
  }
}
