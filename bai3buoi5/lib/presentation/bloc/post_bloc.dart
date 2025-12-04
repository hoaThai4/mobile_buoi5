import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_social_app/domain/usecases/create_post_usecase.dart';
import 'package:photo_social_app/domain/usecases/get_all_posts_usecase.dart';
import 'package:photo_social_app/domain/usecases/watch_all_posts_usecase.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';
import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository postRepository;
  final CreatePostUseCase createPostUseCase;
  final GetAllPostsUseCase getAllPostsUseCase;
  final WatchAllPostsUseCase watchAllPostsUseCase;

  PostBloc({
    required this.postRepository,
    required this.createPostUseCase,
    required this.getAllPostsUseCase,
    required this.watchAllPostsUseCase,
    // optional - update usecase can be injected later if needed
  }) : super(const PostInitialState()) {
    on<GetAllPostsRequested>(_onGetAllPostsRequested);
    on<CreatePostRequested>(_onCreatePostRequested);
    on<WatchPostsRequested>(_onWatchPostsRequested);
    on<LikePostRequested>(_onLikePostRequested);
    on<UnlikePostRequested>(_onUnlikePostRequested);
    on<DeletePostRequested>(_onDeletePostRequested);
    on<UpdatePostDescriptionRequested>(_onUpdatePostDescriptionRequested);
  }

  Future<void> _onGetAllPostsRequested(
    GetAllPostsRequested event,
    Emitter<PostState> emit,
  ) async {
    emit(const PostLoadingState());
    try {
      final posts = await getAllPostsUseCase();
      emit(PostsLoadedState(posts: posts));
    } catch (e) {
      emit(PostFailureState(message: e.toString()));
    }
  }

  Future<void> _onCreatePostRequested(
    CreatePostRequested event,
    Emitter<PostState> emit,
  ) async {
    emit(const PostLoadingState());
    try {
      final post = await createPostUseCase(
        event.userId,
        event.username,
        event.description,
        event.imageFile,
        event.userAvatarUrl,
      );
      emit(PostCreatedState(post: post));

      // Refresh feed after creating post
      await Future.delayed(const Duration(milliseconds: 500));
      await emit.forEach(
        watchAllPostsUseCase(),
        onData: (posts) => PostsLoadedState(posts: posts),
        onError: (error, stackTrace) =>
            PostFailureState(message: error.toString()),
      );
    } catch (e) {
      emit(PostFailureState(message: e.toString()));
    }
  }

  Future<void> _onWatchPostsRequested(
    WatchPostsRequested event,
    Emitter<PostState> emit,
  ) async {
    try {
      await emit.forEach(
        watchAllPostsUseCase(),
        onData: (posts) => PostsLoadedState(posts: posts),
        onError: (error, stackTrace) =>
            PostFailureState(message: error.toString()),
      );
    } catch (e) {
      emit(PostFailureState(message: e.toString()));
    }
  }

  Future<void> _onLikePostRequested(
    LikePostRequested event,
    Emitter<PostState> emit,
  ) async {
    print('=== LIKE POST REQUESTED ===');
    print('PostId: ${event.postId}, UserId: ${event.userId}');
    try {
      await postRepository.likePost(event.postId, event.userId);
      print('Like success, fetching updated posts...');
      // After liking, fetch updated posts from watch stream
      await emit.forEach(
        watchAllPostsUseCase(),
        onData: (posts) {
          print('Posts updated, count: ${posts.length}');
          return PostsLoadedState(posts: posts);
        },
        onError: (error, stackTrace) {
          print('Error in watch: $error');
          return PostFailureState(message: error.toString());
        },
      );
    } catch (e) {
      print('Like error: $e');
      emit(PostFailureState(message: e.toString()));
    }
  }

  Future<void> _onUnlikePostRequested(
    UnlikePostRequested event,
    Emitter<PostState> emit,
  ) async {
    print('=== UNLIKE POST REQUESTED ===');
    print('PostId: ${event.postId}, UserId: ${event.userId}');
    try {
      await postRepository.unlikePost(event.postId, event.userId);
      print('Unlike success, fetching updated posts...');
      // After unliking, fetch updated posts from watch stream
      await emit.forEach(
        watchAllPostsUseCase(),
        onData: (posts) {
          print('Posts updated, count: ${posts.length}');
          return PostsLoadedState(posts: posts);
        },
        onError: (error, stackTrace) {
          print('Error in watch: $error');
          return PostFailureState(message: error.toString());
        },
      );
    } catch (e) {
      print('Unlike error: $e');
      emit(PostFailureState(message: e.toString()));
    }
  }

  Future<void> _onDeletePostRequested(
    DeletePostRequested event,
    Emitter<PostState> emit,
  ) async {
    try {
      await postRepository.deletePost(event.postId, event.userId);
      emit(PostDeletedState(postId: event.postId));
    } catch (e) {
      emit(PostFailureState(message: e.toString()));
    }
  }

  Future<void> _onUpdatePostDescriptionRequested(
    UpdatePostDescriptionRequested event,
    Emitter<PostState> emit,
  ) async {
    try {
      await postRepository.updatePostDescription(
          event.postId, event.description, event.userId);
      // after update, refresh posts via watch stream
      await emit.forEach(
        watchAllPostsUseCase(),
        onData: (posts) => PostsLoadedState(posts: posts),
        onError: (error, stackTrace) =>
            PostFailureState(message: error.toString()),
      );
    } catch (e) {
      emit(PostFailureState(message: e.toString()));
    }
  }
}
