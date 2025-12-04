import 'package:photo_social_app/domain/entities/post_entity.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';

class WatchAllPostsUseCase {
  final PostRepository repository;

  WatchAllPostsUseCase(this.repository);

  Stream<List<PostEntity>> call() {
    return repository.watchAllPosts();
  }
}
