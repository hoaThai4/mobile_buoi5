import 'package:equatable/equatable.dart';

class PostModel extends Equatable {
  final String id;
  final String userId;
  final String username;
  final String? userAvatarUrl;
  final String imageUrl;
  final String description;
  final DateTime createdAt;
  final int likes;
  final List<String> likedBy;

  const PostModel({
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

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      username: json['username'] ?? '',
      userAvatarUrl: json['userAvatarUrl'],
      imageUrl: json['imageUrl'] ?? '',
      description: json['description'] ?? '',
      createdAt: json['createdAt'] is DateTime
          ? json['createdAt']
          : DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      likes: json['likes'] ?? 0,
      likedBy: List<String>.from(json['likedBy'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'username': username,
      'userAvatarUrl': userAvatarUrl,
      'imageUrl': imageUrl,
      'description': description,
      'createdAt': createdAt.toIso8601String(),
      'likes': likes,
      'likedBy': likedBy,
    };
  }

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
