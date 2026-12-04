import '../data/models/auth_response.dart';

sealed class LoginState {
  const LoginState();
}

class LoginInitial extends LoginState {
  const LoginInitial();
}

class LoginLoading extends LoginState {
  const LoginLoading();
}

class LoginSuccess extends LoginState {
  final AuthResponse response;
  const LoginSuccess(this.response);
}

class LoginError extends LoginState {
  final String message;
  const LoginError(this.message);
}
