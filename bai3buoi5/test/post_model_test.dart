import 'package:flutter_test/flutter_test.dart';
import 'package:photo_social_app/data/models/post_model.dart';

void main() {
  group('PostModel', () {
    test('PostModel should be created from JSON', () {
      // Arrange
      final now = DateTime.now();
      final json = {
        'id': 'post123',
        'userId': 'user123',
        'username': 'testuser',
        'imageUrl': 'https://example.com/image.jpg',
        'description': 'Test description',
        'createdAt': now.toIso8601String(),
        'likes': 5,
      };

      // Act
      final post = PostModel.fromJson(json);

      // Assert
      expect(post.id, 'post123');
      expect(post.userId, 'user123');
      expect(post.username, 'testuser');
      expect(post.imageUrl, 'https://example.com/image.jpg');
      expect(post.description, 'Test description');
      expect(post.likes, 5);
    });

    test('PostModel should convert to JSON', () {
      // Arrange
      final now = DateTime.now();
      final post = PostModel(
        id: 'post123',
        userId: 'user123',
        username: 'testuser',
        imageUrl: 'https://example.com/image.jpg',
        description: 'Test description',
        createdAt: now,
        likes: 5,
      );

      // Act
      final json = post.toJson();

      // Assert
      expect(json['id'], 'post123');
      expect(json['userId'], 'user123');
      expect(json['username'], 'testuser');
      expect(json['imageUrl'], 'https://example.com/image.jpg');
      expect(json['description'], 'Test description');
      expect(json['likes'], 5);
    });

    test('PostModel should have default likes value of 0', () {
      // Arrange
      final now = DateTime.now();

      // Act
      final post = PostModel(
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

    test('PostModel should handle missing fields in JSON', () {
      // Arrange
      final json = <String, dynamic>{};

      // Act
      final post = PostModel.fromJson(json);

      // Assert
      expect(post.id, '');
      expect(post.userId, '');
      expect(post.username, '');
      expect(post.imageUrl, '');
      expect(post.description, '');
      expect(post.likes, 0);
    });
  });
}
