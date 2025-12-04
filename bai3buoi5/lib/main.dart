import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:photo_social_app/firebase_options.dart';
import 'package:photo_social_app/presentation/pages/login_page.dart';
import 'package:photo_social_app/presentation/pages/signup_page.dart';
import 'package:photo_social_app/presentation/pages/home_page.dart';
import 'package:photo_social_app/presentation/pages/create_post_page.dart';
import 'package:photo_social_app/presentation/pages/profile_page.dart';
import 'package:photo_social_app/presentation/bloc/auth_bloc.dart';
import 'package:photo_social_app/presentation/bloc/auth_state.dart';
import 'package:photo_social_app/presentation/bloc/post_bloc.dart';
import 'service_locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // Disable app verification for development/testing
  // This prevents "empty reCAPTCHA token" warnings during sign in
  FirebaseAuth.instance.setSettings(appVerificationDisabledForTesting: true);

  // Set Firebase Auth language to suppress X-Firebase-Locale warning
  FirebaseAuth.instance.setLanguageCode('vi');

  setupServiceLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(create: (context) => getIt<AuthBloc>()),
        BlocProvider<PostBloc>(create: (context) => getIt<PostBloc>()),
      ],
      child: MaterialApp(
        title: 'Photo Social',
        theme: ThemeData(
          primarySwatch: Colors.teal,
          useMaterial3: true,
          scaffoldBackgroundColor: Colors.grey[50],
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 1,
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          floatingActionButtonTheme: const FloatingActionButtonThemeData(
            backgroundColor: Colors.teal,
            foregroundColor: Colors.white,
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(fontSize: 14.0),
            bodyMedium: TextStyle(fontSize: 13.0),
            titleLarge: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w600),
          ),
        ),
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticatedState) {
              return const HomePage();
            }
            return const LoginPage();
          },
        ),
        routes: {
          '/login': (context) => const LoginPage(),
          '/signup': (context) => const SignUpPage(),
          '/home': (context) => const HomePage(),
          '/create-post': (context) => const CreatePostPage(),
          '/profile': (context) => const ProfilePage(),
        },
      ),
    );
  }
}
