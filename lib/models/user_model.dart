// lib/models/user_model.dart

class User {
  int? id;
  final String username;
  final String password;

  User({this.id, required this.username, required this.password});

  // Konversi dari Map (dari database) ke objek User
  factory User.fromMap(Map<String, dynamic> json) => User(
        id: json['id'],
        username: json['username'],
        password: json['password'],
      );

  // Konversi dari objek User ke Map (untuk database)
  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'password': password,
      };
}