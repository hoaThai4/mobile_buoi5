import 'package:flutter_test/flutter_test.dart';
import 'package:photo_social_app/domain/entities/post_entity.dart';

void main() {
  group('PostEntity', () {
    test('Post entity should be created with correct values', () {
      // Arrange
      final now = DateTime.now();
      const userId = 'user123';
      const username = 'testuser';
      const imageUrl = 'https://example.com/image.jpg';
      const description = 'Test description';

      // Act
      final post = PostEntity(
        id: 'post123',
        userId: userId,
        username: username,
        imageUrl: imageUrl,
        description: description,
        createdAt: now,
        likes: 5,
      );

      // Assert
      expect(post.id, 'post123');
      expect(post.userId, userId);
      expect(post.username, username);
      expect(post.imageUrl, imageUrl);
      expect(post.description, description);
      expect(post.createdAt, now);
      expect(post.likes, 5);
    });

    test('Post entity should have default likes value of 0', () {
      // Arrange
      final now = DateTime.now();

      // Act
      final post = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: now,
      );

      // Assert
      expect(post.likes, 0);
    });

    test('Two posts with same values should be equal', () {
      // Arrange
      final now = DateTime.now();

      final post1 = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: now,
        likes: 5,
      );

      final post2 = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: now,
        likes: 5,
      );

      // Assert
      expect(post1, post2);
    });

    test('Posts with different IDs should not be equal', () {
      // Arrange
      final now = DateTime.now();

      final post1 = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: now,
        likes: 5,
      );

      final post2 = PostEntity(
        id: 'post456',
        userId: 'user123',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: now,
        likes: 5,
      );

      // Assert
      expect(post1 == post2, false);
    });
  });
}
