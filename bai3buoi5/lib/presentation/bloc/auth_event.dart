import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthSignUpRequested extends AuthEvent {
  final String email;
  final String password;
  final String username;

  const AuthSignUpRequested({
    required this.email,
    required this.password,
    required this.username,
  });

  @override
  List<Object?> get props => [email, password, username];
}

class AuthSignInRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthSignInRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class AuthSignOutRequested extends AuthEvent {
  const AuthSignOutRequested();
}

class AuthCheckStatusRequested extends AuthEvent {
  const AuthCheckStatusRequested();
}

class AuthStateChanged extends AuthEvent {
  final dynamic user;

  const AuthStateChanged(this.user);

  @override
  List<Object?> get props => [user];
}

class AuthUpdateProfileRequested extends AuthEvent {
  final String username;
  final String bio;
  final String? avatarUrl;

  const AuthUpdateProfileRequested({
    required this.username,
    required this.bio,
    this.avatarUrl,
  });

  @override
  List<Object?> get props => [username, bio, avatarUrl];
}
