import 'package:photo_social_app/domain/entities/user_entity.dart';
import 'package:photo_social_app/domain/repositories/auth_repository.dart';

class SignUpUseCase {
  final AuthRepository repository;

  SignUpUseCase(this.repository);

  Future<UserEntity> call(
    String email,
    String password,
    String username,
  ) {
    return repository.signUp(email, password, username);
  }
}
