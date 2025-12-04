import 'package:equatable/equatable.dart';

class PostEntity extends Equatable {
  final String id;
  final String userId;
  final String username;
  final String? userAvatarUrl;
  final String imageUrl;
  final String description;
  final DateTime createdAt;
  final int likes;
  final List<String> likedBy;

  const PostEntity({
    required this.id,
    required this.userId,
    required this.username,
    this.userAvatarUrl,
    required this.imageUrl,
    required this.description,
    required this.createdAt,
    this.likes = 0,
    this.likedBy = const [],
  });

  @override
  List<Object?> get props => [
        id,
        userId,
        username,
        userAvatarUrl,
        imageUrl,
        description,
        createdAt,
        likes,
        likedBy,
      ];
}
