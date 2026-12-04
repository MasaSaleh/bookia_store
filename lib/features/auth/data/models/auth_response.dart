import 'user_model.dart';

class AuthResponse {
  final UserModel user;
  final String token;
  final String message;

  const AuthResponse({
    required this.user,
    required this.token,
    required this.message,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token']?.toString() ?? '',
      message: json['message']?.toString() ?? '',
    );
  }
}
