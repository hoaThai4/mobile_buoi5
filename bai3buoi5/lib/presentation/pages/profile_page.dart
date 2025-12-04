import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:photo_social_app/presentation/bloc/auth_bloc.dart';
import 'package:photo_social_app/presentation/bloc/auth_event.dart';
import 'package:photo_social_app/presentation/bloc/auth_state.dart';
import 'package:photo_social_app/service_locator.dart';
import 'package:photo_social_app/data/datasources/post_remote_datasource.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final ImagePicker _picker = ImagePicker();
  final usernameController = TextEditingController();
  final bioController = TextEditingController();
  String? avatarUrl;
  File? selectedImageFile;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthAuthenticatedState) {
      usernameController.text = authState.user.username;
      bioController.text = authState.user.bio ?? '';
      avatarUrl = authState.user.avatarUrl;
      print(
          'DEBUG: Loaded user - username: ${authState.user.username}, avatar: $avatarUrl');
    }
  }

  ImageProvider? _getAvatarImage() {
    if (avatarUrl == null || avatarUrl!.isEmpty) return null;

    try {
      if (avatarUrl!.startsWith('http')) {
        return NetworkImage(avatarUrl!);
      } else {
        // Local file path
        final file = File(avatarUrl!);
        if (file.existsSync()) {
          return FileImage(file);
        }
      }
    } catch (e) {
      print('Error loading avatar: $e');
    }
    return null;
  }

  Future<void> _uploadAvatar() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );

      if (image == null) return;

      setState(() => isLoading = true);

      // Store file for later upload to Cloudinary
      selectedImageFile = File(image.path);
      // Show preview with file path
      avatarUrl = image.path;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Avatar selected! Click Save to upload.')),
      );
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error selecting avatar: $e')),
      );
    }
  }

  Future<void> _saveProfile() async {
    if (usernameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username cannot be empty')),
      );
      return;
    }

    String? finalAvatarUrl = avatarUrl;

    // If new image selected, upload to Cloudinary first
    if (selectedImageFile != null) {
      try {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Uploading avatar...')),
        );

        final postDataSource = getIt<PostRemoteDataSource>();
        finalAvatarUrl =
            await postDataSource.uploadAvatarToCloudinary(selectedImageFile!);

        // Clear the selected file after upload
        selectedImageFile = null;
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error uploading avatar: $e')),
        );
        return;
      }
    }

    context.read<AuthBloc>().add(
          AuthUpdateProfileRequested(
            username: usernameController.text,
            bio: bioController.text,
            avatarUrl: finalAvatarUrl,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chỉnh sửa hồ sơ'),
        centerTitle: true,
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthFailureState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Error: ${state.message}')),
            );
          } else if (state is AuthAuthenticatedState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Profile saved successfully!')),
            );
            Navigator.pop(context);
          }
        },
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Avatar section
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.grey[300],
                        backgroundImage: _getAvatarImage(),
                        child: _getAvatarImage() == null
                            ? const Icon(Icons.person, size: 60)
                            : null,
                      ),
                      GestureDetector(
                        onTap: state is AuthLoadingState ? null : _uploadAvatar,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          padding: const EdgeInsets.all(8),
                          child: isLoading
                              ? const SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white,
                                    ),
                                  ),
                                )
                              : const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 24,
                                ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // Email (read-only)
                  TextField(
                    enabled: false,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                    ),
                    controller: TextEditingController(
                      text: state is AuthAuthenticatedState
                          ? state.user.email
                          : '',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Username
                  TextField(
                    controller: usernameController,
                    enabled: state is! AuthLoadingState,
                    decoration: InputDecoration(
                      labelText: 'Tên người dùng',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.person),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Bio
                  TextField(
                    controller: bioController,
                    enabled: state is! AuthLoadingState,
                    decoration: InputDecoration(
                      labelText: 'Tiểu sử',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      prefixIcon: const Icon(Icons.info),
                    ),
                    maxLines: 3,
                    maxLength: 150,
                  ),
                  const SizedBox(height: 24),

                  // Save button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed:
                          state is AuthLoadingState ? null : _saveProfile,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: state is AuthLoadingState
                          ? const SizedBox(
                              height: 24,
                              width: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Text('Lưu hồ sơ'),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    usernameController.dispose();
    bioController.dispose();
    super.dispose();
  }
}
