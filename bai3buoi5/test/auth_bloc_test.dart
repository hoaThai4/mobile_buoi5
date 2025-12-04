import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:photo_social_app/domain/entities/user_entity.dart';
import 'package:photo_social_app/domain/repositories/auth_repository.dart';
import 'package:photo_social_app/domain/usecases/sign_in_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_out_usecase.dart';
import 'package:photo_social_app/domain/usecases/sign_up_usecase.dart';
import 'package:photo_social_app/presentation/bloc/auth_bloc.dart';
import 'package:photo_social_app/presentation/bloc/auth_event.dart';
import 'package:photo_social_app/presentation/bloc/auth_state.dart';
import 'package:bloc_test/bloc_test.dart';

// Mock classes
class MockAuthRepository extends Mock implements AuthRepository {}
class MockSignUpUseCase extends Mock implements SignUpUseCase {}
class MockSignInUseCase extends Mock implements SignInUseCase {}
class MockSignOutUseCase extends Mock implements SignOutUseCase {}

void main() {
  late MockAuthRepository mockAuthRepository;
  late MockSignUpUseCase mockSignUpUseCase;
  late MockSignInUseCase mockSignInUseCase;
  late MockSignOutUseCase mockSignOutUseCase;
  late AuthBloc authBloc;

  setUp(() {
    mockAuthRepository = MockAuthRepository();
    mockSignUpUseCase = MockSignUpUseCase();
    mockSignInUseCase = MockSignInUseCase();
    mockSignOutUseCase = MockSignOutUseCase();

    // Setup default behavior for authStateChanges
    when(() => mockAuthRepository.authStateChanges()).thenAnswer(
      (_) => Stream.empty(),
    );

    authBloc = AuthBloc(
      authRepository: mockAuthRepository,
      signUpUseCase: mockSignUpUseCase,
      signInUseCase: mockSignInUseCase,
      signOutUseCase: mockSignOutUseCase,
    );
  });

  tearDown(() {
    authBloc.close();
  });

  group('AuthBloc - UpdateProfile', () {
    final testUser = UserEntity(
      id: 'test-uid',
      email: 'test@example.com',
      username: 'testuser',
      bio: 'Test bio',
      avatarUrl: 'https://example.com/avatar.jpg',
      createdAt: DateTime.now(),
    );

    final updatedUser = UserEntity(
      id: 'test-uid',
      email: 'test@example.com',
      username: 'updated_username',
      bio: 'Updated bio',
      avatarUrl: 'https://example.com/avatar-updated.jpg',
      createdAt: DateTime.now(),
    );

    test('initial state is AuthInitialState', () {
      expect(authBloc.state, equals(const AuthInitialState()));
    });

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoadingState, AuthAuthenticatedState] when UpdateProfile succeeds',
      setUp: () {
        when(() => mockAuthRepository.getCurrentUser()).thenAnswer(
          (_) async => testUser,
        );
        when(
          () => mockAuthRepository.updateUserProfile(
            testUser.id,
            'updated_username',
            'Updated bio',
            'https://example.com/avatar-updated.jpg',
          ),
        ).thenAnswer((_) async => updatedUser);
      },
      build: () => authBloc,
      seed: () => AuthAuthenticatedState(user: testUser),
      act: (bloc) => bloc.add(
        const AuthUpdateProfileRequested(
          username: 'updated_username',
          bio: 'Updated bio',
          avatarUrl: 'https://example.com/avatar-updated.jpg',
        ),
      ),
      expect: () => [
        const AuthLoadingState(),
        AuthAuthenticatedState(user: updatedUser),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoadingState, AuthFailureState] when UpdateProfile fails',
      setUp: () {
        when(() => mockAuthRepository.getCurrentUser()).thenAnswer(
          (_) async => testUser,
        );
        when(
          () => mockAuthRepository.updateUserProfile(
            any(),
            any(),
            any(),
            any(),
          ),
        ).thenThrow(Exception('Update failed'));
      },
      build: () => authBloc,
      seed: () => AuthAuthenticatedState(user: testUser),
      act: (bloc) => bloc.add(
        const AuthUpdateProfileRequested(
          username: 'new_username',
          bio: 'New bio',
        ),
      ),
      expect: () => [
        const AuthLoadingState(),
        isA<AuthFailureState>().having(
          (state) => state.message,
          'message',
          contains('Failed to update profile'),
        ),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoadingState, AuthFailureState] when user not authenticated',
      setUp: () {
        when(() => mockAuthRepository.getCurrentUser()).thenAnswer(
          (_) async => null,
        );
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(
        const AuthUpdateProfileRequested(
          username: 'new_username',
          bio: 'New bio',
        ),
      ),
      expect: () => [
        const AuthLoadingState(),
        const AuthFailureState(message: 'User not authenticated'),
      ],
    );
  });

  group('UserEntity', () {
    test('supports value equality', () {
      final user1 = UserEntity(
        id: '1',
        email: 'test@example.com',
        username: 'testuser',
        bio: 'Bio',
        avatarUrl: 'https://example.com/avatar.jpg',
        createdAt: DateTime(2024, 1, 1),
      );

      final user2 = UserEntity(
        id: '1',
        email: 'test@example.com',
        username: 'testuser',
        bio: 'Bio',
        avatarUrl: 'https://example.com/avatar.jpg',
        createdAt: DateTime(2024, 1, 1),
      );

      expect(user1, equals(user2));
    });

    test('props contains all fields', () {
      final user = UserEntity(
        id: '1',
        email: 'test@example.com',
        username: 'testuser',
        bio: 'Bio',
        avatarUrl: 'https://example.com/avatar.jpg',
        createdAt: DateTime(2024, 1, 1),
      );

      expect(user.props, [
        '1',
        'test@example.com',
        'testuser',
        null, // photoUrl
        'https://example.com/avatar.jpg',
        'Bio',
        user.createdAt,
      ]);
    });
  });
}
