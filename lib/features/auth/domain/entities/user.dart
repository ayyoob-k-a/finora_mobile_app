import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final String password;
  final String? gender;
  final String? profession;
  final String? profilePicturePath;
  final DateTime createdAt;
  final DateTime updatedAt;

  const User({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    this.gender,
    this.profession,
    this.profilePicturePath,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phone,
        password,
        gender,
        profession,
        profilePicturePath,
        createdAt,
        updatedAt,
      ];

  User copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    String? password,
    String? gender,
    String? profession,
    String? profilePicturePath,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      password: password ?? this.password,
      gender: gender ?? this.gender,
      profession: profession ?? this.profession,
      profilePicturePath: profilePicturePath ?? this.profilePicturePath,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
