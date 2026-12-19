class User {
  final String userId;
  final String email;
  final List<String> roles;
  final List<String> permissions;

  const User({required this.userId, required this.email, required this.roles, required this.permissions});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['userId'] as String,
      email: json['email'] as String,
      roles: List<String>.from(json['roles']),
      permissions: List<String>.from(json['permissions']),
    );
  }
}
