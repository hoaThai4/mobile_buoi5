import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  const PostEvent();

  @override
  List<Object?> get props => [];
}

class GetAllPostsRequested extends PostEvent {
  const GetAllPostsRequested();
}

class CreatePostRequested extends PostEvent {
  final String userId;
  final String username;
  final String description;
  final File imageFile;
  final String? userAvatarUrl;

  const CreatePostRequested({
    required this.userId,
    required this.username,
    required this.description,
    required this.imageFile,
    this.userAvatarUrl,
  });

  @override
  List<Object?> get props =>
      [userId, username, description, imageFile, userAvatarUrl];
}

class WatchPostsRequested extends PostEvent {
  const WatchPostsRequested();
}

class LikePostRequested extends PostEvent {
  final String postId;
  final String userId;

  const LikePostRequested({
    required this.postId,
    required this.userId,
  });

  @override
  List<Object?> get props => [postId, userId];
}

class UnlikePostRequested extends PostEvent {
  final String postId;
  final String userId;

  const UnlikePostRequested({
    required this.postId,
    required this.userId,
  });

  @override
  List<Object?> get props => [postId, userId];
}

class DeletePostRequested extends PostEvent {
  final String postId;
  final String userId;

  const DeletePostRequested({
    required this.postId,
    required this.userId,
  });

  @override
  List<Object?> get props => [postId, userId];
}

class UpdatePostDescriptionRequested extends PostEvent {
  final String postId;
  final String description;
  final String userId;

  const UpdatePostDescriptionRequested({
    required this.postId,
    required this.description,
    required this.userId,
  });

  @override
  List<Object?> get props => [postId, description, userId];
}
