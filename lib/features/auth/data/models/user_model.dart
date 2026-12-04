class UserModel {
  final String name;
  final String email;
  final String? role;

  const UserModel({required this.name, required this.email, this.role});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString(),
    );
  }
}
