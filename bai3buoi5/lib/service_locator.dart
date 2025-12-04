import 'package:get_it/get_it.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:photo_social_app/data/datasources/auth_remote_datasource.dart';
import 'package:photo_social_app/data/datasources/post_remote_datasource.dart';
import 'package:photo_social_app/data/repositories/auth_repository_impl.dart';
import 'package:photo_social_app/data/repositories/post_repository_impl.dart';
import 'package:photo_social_app/domain/repositories/auth_repository.dart';
import 'package:photo_social_app/domain/repositories/post_repository.dart';
import 'package:photo_social_app/domain/usecases/create_post_usecase.dart';
import 'package:photo_social_app/domain/usecases/get_all_posts_usecase.dart';
import 'package:photo_social_app/domain/usecases/watch_all_posts_usecase.dart';
import 'package:photo_social_app/domain/usecases/update_post_description_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_in_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_out_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_up_usecase.dart';
import 'package:photo_social_app/presentation/bloc/auth_bloc.dart';
import 'package:photo_social_app/presentation/bloc/post_bloc.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // External
  getIt.registerSingleton<FirebaseAuth>(FirebaseAuth.instance);
  getIt.registerSingleton<FirebaseFirestore>(FirebaseFirestore.instance);
  getIt.registerSingleton<Dio>(Dio());

  // Data Sources
  getIt.registerSingleton<AuthRemoteDataSource>(
    AuthRemoteDataSourceImpl(
      firebaseAuth: getIt<FirebaseAuth>(),
      firestore: getIt<FirebaseFirestore>(),
    ),
  );

  getIt.registerSingleton<PostRemoteDataSource>(
    PostRemoteDataSourceImpl(
      firestore: getIt<FirebaseFirestore>(),
      dio: getIt<Dio>(),
      cloudinaryUrl: 'https://api.cloudinary.com/v1_1/dsgpp1qvx/image/upload',
      cloudinaryPreset: 'ml_default',
    ),
  );

  // Repositories
  getIt.registerSingleton<AuthRepository>(
    AuthRepositoryImpl(remoteDataSource: getIt<AuthRemoteDataSource>()),
  );

  getIt.registerSingleton<PostRepository>(
    PostRepositoryImpl(remoteDataSource: getIt<PostRemoteDataSource>()),
  );

  // Use Cases - Auth
  getIt.registerSingleton<SignUpUseCase>(
    SignUpUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<SignInUseCase>(
    SignInUseCase(getIt<AuthRepository>()),
  );

  getIt.registerSingleton<SignOutUseCase>(
    SignOutUseCase(getIt<AuthRepository>()),
  );

  // Use Cases - Post
  getIt.registerSingleton<CreatePostUseCase>(
    CreatePostUseCase(getIt<PostRepository>()),
  );

  getIt.registerSingleton<UpdatePostDescriptionUseCase>(
    UpdatePostDescriptionUseCase(getIt<PostRepository>()),
  );

  getIt.registerSingleton<GetAllPostsUseCase>(
    GetAllPostsUseCase(getIt<PostRepository>()),
  );

  getIt.registerSingleton<WatchAllPostsUseCase>(
    WatchAllPostsUseCase(getIt<PostRepository>()),
  );

  // BLoCs
  getIt.registerSingleton<AuthBloc>(
    AuthBloc(
      authRepository: getIt<AuthRepository>(),
      signUpUseCase: getIt<SignUpUseCase>(),
      signInUseCase: getIt<SignInUseCase>(),
      signOutUseCase: getIt<SignOutUseCase>(),
    ),
  );

  getIt.registerSingleton<PostBloc>(
    PostBloc(
      postRepository: getIt<PostRepository>(),
      createPostUseCase: getIt<CreatePostUseCase>(),
      getAllPostsUseCase: getIt<GetAllPostsUseCase>(),
      watchAllPostsUseCase: getIt<WatchAllPostsUseCase>(),
    ),
  );
}
