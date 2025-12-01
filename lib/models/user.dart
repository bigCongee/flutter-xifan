// lib/models/user.dart
class User {
  final String name;
  final String token;

  User({required this.name, required this.token});

  Map<String, dynamic> toJson() => {
        'name': name,
        'token': token,
      };

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] as String? ?? '',
      token: json['token'] as String? ?? '',
    );
  }
}