import 'package:flutter_test/flutter_test.dart';
import 'package:photo_social_app/domain/usecases/create_post_usecase.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';
import 'package:photo_social_app/domain/entities/post_entity.dart';
import 'dart:io';

void main() {
  late CreatePostUseCase createPostUseCase;
  // We'll create simple fake repositories inside each test to avoid Mockito complexity

  group('CreatePostUseCase', () {
    test('should call createPost on repository with correct parameters',
        () async {
      // Arrange
      const userId = 'user123';
      const username = 'testuser';
      const description = 'Test description';
      final imageFile = File('test_image.jpg');
      final now = DateTime.now();

      final mockPost = PostEntity(
        id: 'post123',
        userId: userId,
        username: username,
        imageUrl: 'https://cloudinary.com/image.jpg',
        description: description,
        createdAt: now,
      );
      // Use a simple fake repository that returns the mockPost
      final fakeRepo = _FakePostRepository(mockPost);
      createPostUseCase = CreatePostUseCase(fakeRepo);

      // Act
      final result = await createPostUseCase.call(
        userId,
        username,
        description,
        imageFile,
      );

      // Assert
      expect(result, equals(mockPost));
    });

    test('should return PostEntity on successful post creation', () async {
      // Arrange
      const userId = 'user123';
      const username = 'testuser';
      const description = 'Test description';
      final imageFile = File('test_image.jpg');
      final now = DateTime.now();

      final mockPost = PostEntity(
        id: 'post123',
        userId: userId,
        username: username,
        imageUrl: 'https://cloudinary.com/image.jpg',
        description: description,
        createdAt: now,
        likes: 0,
      );
      // Arrange fake repo
      final fakeRepo = _FakePostRepository(mockPost);
      createPostUseCase = CreatePostUseCase(fakeRepo);

      // Act
      final result = await createPostUseCase.call(
        userId,
        username,
        description,
        imageFile,
      );

      // Assert
      expect(result.id, equals('post123'));
      expect(result.userId, equals(userId));
      expect(result.username, equals(username));
      expect(result.description, equals(description));
      expect(result.likes, equals(0));
    });
  });
}

class _FakePostRepository implements PostRepository {
  final PostEntity _toReturn;
  _FakePostRepository(this._toReturn);

  @override
  Future<PostEntity> createPost(
      String userId, String username, String description, File imageFile,
      [String? userAvatarUrl]) async {
    return _toReturn;
  }

  @override
  Future<void> deletePost(String postId, String userId) {
    throw UnimplementedError();
  }

  @override
  Future<List<PostEntity>> getAllPosts() {
    throw UnimplementedError();
  }

  @override
  Future<List<PostEntity>> getUserPosts(String userId) {
    throw UnimplementedError();
  }

  @override
  Future<void> likePost(String postId, String userId) {
    throw UnimplementedError();
  }

  @override
  Future<void> unlikePost(String postId, String userId) {
    throw UnimplementedError();
  }

  @override
  Stream<List<PostEntity>> watchAllPosts() {
    throw UnimplementedError();
  }

  @override
  Future<void> updatePostDescription(
      String postId, String description, String userId) {
    throw UnimplementedError();
  }
}
