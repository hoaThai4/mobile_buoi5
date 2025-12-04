import 'package:photo_social_app/domain/entities/user_entity.dart';
import 'package:photo_social_app/domain/repositories/auth_repository.dart';

class SignInUseCase {
  final AuthRepository repository;

  SignInUseCase(this.repository);

  Future<UserEntity> call(String email, String password) {
    return repository.signIn(email, password);
  }
}
