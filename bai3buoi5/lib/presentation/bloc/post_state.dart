import 'package:equatable/equatable.dart';
import 'package:photo_social_app/domain/entities/post_entity.dart';

abstract class PostState extends Equatable {
  const PostState();

  @override
  List<Object?> get props => [];
}

class PostInitialState extends PostState {
  const PostInitialState();
}

class PostLoadingState extends PostState {
  const PostLoadingState();
}

class PostsLoadedState extends PostState {
  final List<PostEntity> posts;

  const PostsLoadedState({required this.posts});

  @override
  List<Object?> get props => [posts];
}

class PostCreatedState extends PostState {
  final PostEntity post;

  const PostCreatedState({required this.post});

  @override
  List<Object?> get props => [post];
}

class PostFailureState extends PostState {
  final String message;

  const PostFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}

class PostLikedState extends PostState {
  final String postId;

  const PostLikedState({required this.postId});

  @override
  List<Object?> get props => [postId];
}

class PostUnlikedState extends PostState {
  final String postId;

  const PostUnlikedState({required this.postId});

  @override
  List<Object?> get props => [postId];
}

class PostDeletedState extends PostState {
  final String postId;

  const PostDeletedState({required this.postId});

  @override
  List<Object?> get props => [postId];
}
