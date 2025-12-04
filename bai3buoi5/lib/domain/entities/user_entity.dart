import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String email;
  final String username;
  final String? photoUrl;
  final String? avatarUrl;
  final String? bio;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.email,
    required this.username,
    this.photoUrl,
    this.avatarUrl,
    this.bio,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, email, username, photoUrl, avatarUrl, bio, createdAt];
}
