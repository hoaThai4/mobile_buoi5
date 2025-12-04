import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_social_app/presentation/bloc/post_bloc.dart';
import 'package:photo_social_app/presentation/bloc/post_event.dart';
import 'package:photo_social_app/presentation/bloc/post_state.dart';
import 'package:photo_social_app/presentation/bloc/auth_bloc.dart';
import 'package:photo_social_app/presentation/bloc/auth_event.dart';
import 'package:photo_social_app/presentation/bloc/auth_state.dart';
import 'package:photo_social_app/presentation/widgets/post_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<PostBloc>().add(const WatchPostsRequested());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mạng Ảnh'),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.of(context).pushNamed('/profile');
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthBloc>().add(const AuthSignOutRequested());
              Navigator.of(context).pushReplacementNamed('/login');
            },
          ),
        ],
      ),
      body: BlocBuilder<PostBloc, PostState>(
        builder: (context, state) {
          if (state is PostLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is PostFailureState) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }

          if (state is PostsLoadedState) {
            final posts = state.posts;

            if (posts.isEmpty) {
              return const Center(
                child: Text('Chưa có bài viết. Hãy chia sẻ ảnh của bạn!'),
              );
            }

            return BlocBuilder<AuthBloc, dynamic>(
              builder: (context, authState) {
                final currentUserId = (authState is AuthAuthenticatedState)
                    ? authState.user.id
                    : '';

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<PostBloc>().add(const GetAllPostsRequested());
                  },
                  child: ListView.builder(
                    itemCount: posts.length,
                    itemBuilder: (context, index) {
                      final post = posts[index];
                      final isLiked = post.likedBy.contains(currentUserId);

                      return PostCard(
                        post: post,
                        currentUserId: currentUserId,
                        isLiked: isLiked,
                        onLike: () {
                          if (isLiked) {
                            context.read<PostBloc>().add(
                                  UnlikePostRequested(
                                    postId: post.id,
                                    userId: currentUserId,
                                  ),
                                );
                          } else {
                            context.read<PostBloc>().add(
                                  LikePostRequested(
                                    postId: post.id,
                                    userId: currentUserId,
                                  ),
                                );
                          }
                        },
                        onDelete: () {
                          context.read<PostBloc>().add(
                                DeletePostRequested(
                                  postId: post.id,
                                  userId: currentUserId,
                                ),
                              );
                        },
                        onEdit: (newDesc) {
                          context.read<PostBloc>().add(
                                UpdatePostDescriptionRequested(
                                  postId: post.id,
                                  description: newDesc,
                                  userId: currentUserId,
                                ),
                              );
                        },
                      );
                    },
                  ),
                );
              },
            );
          }

          return const Center(child: Text('No data'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/create-post');
        },
        child: const Icon(Icons.add_a_photo),
      ),
    );
  }
}
