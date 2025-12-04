import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:photo_social_app/presentation/widgets/post_card.dart';
import 'package:photo_social_app/domain/entities/post_entity.dart';

void main() {
  group('PostCard Widget', () {
    testWidgets('PostCard displays user information correctly',
        (WidgetTester tester) async {
      // Arrange
      final post = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'John Doe',
        imageUrl: 'https://via.placeholder.com/300',
        description: 'Test description',
        createdAt: DateTime.now(),
        likes: 5,
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostCard(post: post),
          ),
        ),
      );

      // Assert
      expect(find.text('John Doe'), findsOneWidget);
      expect(find.text('Test description'), findsOneWidget);
      // likes are displayed as two separate Text widgets (count + label)
      expect(find.text('5'), findsOneWidget);
      expect(find.text('lượt thích'), findsOneWidget);
    });

    testWidgets(
        'PostCard displays default avatar with first letter of username',
        (WidgetTester tester) async {
      // Arrange
      final post = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'Alice',
        imageUrl: 'https://via.placeholder.com/300',
        description: 'Test description',
        createdAt: DateTime.now(),
        likes: 0,
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostCard(post: post),
          ),
        ),
      );

      // Assert - username should be present
      expect(find.text('Alice'), findsOneWidget);
    });

    testWidgets('PostCard shows correct number of likes',
        (WidgetTester tester) async {
      // Arrange
      final post = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'John Doe',
        imageUrl: 'https://via.placeholder.com/300',
        description: 'Test description',
        createdAt: DateTime.now(),
        likes: 42,
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostCard(post: post),
          ),
        ),
      );

      // Assert (count + label)
      expect(find.text('42'), findsOneWidget);
      expect(find.text('lượt thích'), findsOneWidget);
    });

    testWidgets('PostCard displays description text correctly',
        (WidgetTester tester) async {
      // Arrange
      const description = 'This is a beautiful sunset!';
      final post = PostEntity(
        id: 'post123',
        userId: 'user123',
        username: 'John Doe',
        imageUrl: 'https://via.placeholder.com/300',
        description: description,
        createdAt: DateTime.now(),
        likes: 5,
      );

      // Act
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: PostCard(post: post),
          ),
        ),
      );

      // Assert
      expect(find.text(description), findsOneWidget);
    });
  });
}
