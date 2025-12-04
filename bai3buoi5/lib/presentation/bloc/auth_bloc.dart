import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:photo_social_app/domain/usecases/sign_in_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_out_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_up_usecase.dart';
import 'package:photo_social_app/domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final SignUpUseCase signUpUseCase;
  final SignInUseCase signInUseCase;
  final SignOutUseCase signOutUseCase;

  AuthBloc({
    required this.authRepository,
    required this.signUpUseCase,
    required this.signInUseCase,
    required this.signOutUseCase,
  }) : super(const AuthInitialState()) {
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthCheckStatusRequested>(_onCheckStatusRequested);
    on<AuthStateChanged>(_onAuthStateChanged);
    on<AuthUpdateProfileRequested>(_onUpdateProfileRequested);

    // Listen to auth state changes
    authRepository.authStateChanges().listen((user) {
      add(AuthStateChanged(user));
    });
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());
    try {
      final user = await signUpUseCase(event.email, event.password, event.username);
      emit(AuthSuccessState(user: user));
      emit(AuthAuthenticatedState(user: user));
    } catch (e) {
      emit(AuthFailureState(message: e.toString()));
    }
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());
    try {
      final user = await signInUseCase(event.email, event.password);
      emit(AuthSuccessState(user: user));
      emit(AuthAuthenticatedState(user: user));
    } catch (e) {
      emit(AuthFailureState(message: e.toString()));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());
    try {
      await signOutUseCase();
      emit(const AuthUnauthenticatedState());
    } catch (e) {
      emit(AuthFailureState(message: e.toString()));
    }
  }

  Future<void> _onCheckStatusRequested(
    AuthCheckStatusRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final user = await authRepository.getCurrentUser();
      if (user != null) {
        emit(AuthAuthenticatedState(user: user));
      } else {
        emit(const AuthUnauthenticatedState());
      }
    } catch (e) {
      emit(AuthFailureState(message: e.toString()));
    }
  }

  Future<void> _onAuthStateChanged(
    AuthStateChanged event,
    Emitter<AuthState> emit,
  ) async {
    if (event.user != null) {
      emit(AuthAuthenticatedState(user: event.user));
    } else {
      emit(const AuthUnauthenticatedState());
    }
  }

  Future<void> _onUpdateProfileRequested(
    AuthUpdateProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoadingState());
    try {
      final currentState = state;
      String userId;
      
      if (currentState is AuthAuthenticatedState) {
        userId = currentState.user.id;
      } else {
        // Fallback: try to get from authRepository
        final user = await authRepository.getCurrentUser();
        if (user == null) {
          emit(const AuthFailureState(message: 'User not authenticated'));
          return;
        }
        userId = user.id;
      }

      final updatedUser = await authRepository.updateUserProfile(
        userId,
        event.username,
        event.bio,
        event.avatarUrl,
      );

      emit(AuthAuthenticatedState(user: updatedUser));
    } catch (e) {
      emit(AuthFailureState(message: 'Failed to update profile: ${e.toString()}'));
    }
  }
}
