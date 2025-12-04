import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:photo_social_app/data/models/post_model.dart';

abstract class PostRemoteDataSource {
  Future<PostModel> createPost(
    String userId,
    String username,
    String description,
    File imageFile, [
    String? userAvatarUrl,
  ]);
  Future<List<PostModel>> getAllPosts();
  Stream<List<PostModel>> watchAllPosts();
  Future<List<PostModel>> getUserPosts(String userId);
  Future<void> likePost(String postId, String userId);
  Future<void> unlikePost(String postId, String userId);
  Future<void> deletePost(String postId, String userId);
  Future<void> updatePostDescription(
      String postId, String description, String userId);
  Future<String> uploadAvatarToCloudinary(File imageFile);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final FirebaseFirestore firestore;
  final Dio dio;
  final String cloudinaryUrl;
  final String cloudinaryPreset;

  PostRemoteDataSourceImpl({
    required this.firestore,
    required this.dio,
    required this.cloudinaryUrl,
    required this.cloudinaryPreset,
  });

  @override
  Future<PostModel> createPost(
    String userId,
    String username,
    String description,
    File imageFile, [
    String? userAvatarUrl,
  ]) async {
    // Upload image to Cloudinary
    final imageUrl = await _uploadToCloudinary(imageFile);

    // Create post in Firestore
    final postRef = firestore.collection('posts').doc();
    final now = DateTime.now();

    final postModel = PostModel(
      id: postRef.id,
      userId: userId,
      username: username,
      userAvatarUrl: userAvatarUrl,
      imageUrl: imageUrl,
      description: description,
      createdAt: now,
      likes: 0,
    );

    await postRef.set(postModel.toJson());
    return postModel;
  }

  @override
  Future<void> deletePost(String postId, String userId) async {
    await firestore.collection('posts').doc(postId).delete();
  }

  @override
  Future<void> updatePostDescription(
      String postId, String description, String userId) async {
    final postRef = firestore.collection('posts').doc(postId);
    await postRef.update({
      'description': description,
    });
  }

  @override
  Future<List<PostModel>> getAllPosts() async {
    final snapshot = await firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .get();

    // Populate userAvatarUrl from users collection if userId exists
    final posts = <PostModel>[];
    for (final doc in snapshot.docs) {
      var postData = PostModel.fromJson(doc.data());

      // Fetch avatar from users collection if userId exists and is valid
      final userId = postData.userId.trim();
      if (userId.isNotEmpty) {
        try {
          final userDoc = await firestore.collection('users').doc(userId).get();
          if (userDoc.exists && userDoc.data() != null) {
            final avatarUrl = userDoc.data()!['avatarUrl'];
            if (avatarUrl != null && avatarUrl.toString().trim().isNotEmpty) {
              // Create new PostModel with avatar from DB
              postData = PostModel(
                id: postData.id,
                userId: postData.userId,
                username: postData.username,
                userAvatarUrl: avatarUrl,
                imageUrl: postData.imageUrl,
                description: postData.description,
                createdAt: postData.createdAt,
                likes: postData.likes,
                likedBy: postData.likedBy,
              );
            }
          }
        } catch (e) {
          print('Error fetching user avatar in getAllPosts: $e');
          // Silently skip - old posts may not have userId
        }
      }

      posts.add(postData);
    }

    return posts;
  }

  @override
  Future<List<PostModel>> getUserPosts(String userId) async {
    final snapshot = await firestore
        .collection('posts')
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();

    return snapshot.docs.map((doc) => PostModel.fromJson(doc.data())).toList();
  }

  @override
  Future<void> likePost(String postId, String userId) async {
    final postRef = firestore.collection('posts').doc(postId);
    await postRef.update({
      'likes': FieldValue.increment(1),
      'likedBy': FieldValue.arrayUnion([userId]),
    });
  }

  @override
  Future<void> unlikePost(String postId, String userId) async {
    final postRef = firestore.collection('posts').doc(postId);
    await postRef.update({
      'likes': FieldValue.increment(-1),
      'likedBy': FieldValue.arrayRemove([userId]),
    });
  }

  @override
  Stream<List<PostModel>> watchAllPosts() {
    return firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .asyncMap((snapshot) async {
      final posts = <PostModel>[];
      for (final doc in snapshot.docs) {
        var postData = PostModel.fromJson(doc.data());

        // Fetch avatar from users collection if userId exists and is valid
        final userId = postData.userId.trim();
        if (userId.isNotEmpty) {
          try {
            final userDoc =
                await firestore.collection('users').doc(userId).get();
            if (userDoc.exists && userDoc.data() != null) {
              final avatarUrl = userDoc.data()!['avatarUrl'];
              if (avatarUrl != null && avatarUrl.toString().trim().isNotEmpty) {
                postData = PostModel(
                  id: postData.id,
                  userId: postData.userId,
                  username: postData.username,
                  userAvatarUrl: avatarUrl,
                  imageUrl: postData.imageUrl,
                  description: postData.description,
                  createdAt: postData.createdAt,
                  likes: postData.likes,
                  likedBy: postData.likedBy,
                );
              }
            }
          } catch (e) {
            print('Error fetching user avatar in watch: $e');
            // Silently skip - old posts may not have userId
          }
        }

        posts.add(postData);
      }
      return posts;
    });
  }

  @override
  Future<String> uploadAvatarToCloudinary(File imageFile) async {
    return await _uploadToCloudinary(imageFile);
  }

  Future<String> _uploadToCloudinary(File imageFile) async {
    try {
      // Check if file exists
      if (!await imageFile.exists()) {
        throw Exception('Image file not found at path: ${imageFile.path}');
      }

      final bytes = await imageFile.readAsBytes();
      if (bytes.isEmpty) {
        throw Exception('Image file is empty');
      }

      final formData = FormData.fromMap({
        'file': MultipartFile.fromBytes(
          bytes,
          filename: imageFile.path.split('/').last,
        ),
        'upload_preset': cloudinaryPreset,
      });

      final response = await dio.post(
        cloudinaryUrl,
        data: formData,
      );

      if (response.statusCode == 200) {
        return response.data['secure_url'] ?? response.data['url'];
      } else {
        throw Exception(
            'Failed to upload image to Cloudinary: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error uploading to Cloudinary: $e');
    }
  }
}
