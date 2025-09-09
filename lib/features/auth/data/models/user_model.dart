import '../../domain/entities/user.dart';

class UserModel extends User {
  const UserModel({
    super.id,
    required super.name,
    required super.email,
    required super.phone,
    required super.password,
    super.gender,
    super.profession,
    super.profilePicturePath,
    required super.createdAt,
    required super.updatedAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      password: json['password'],
      gender: json['gender'],
      profession: json['profession'],
      profilePicturePath: json['profile_picture_path'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
      'gender': gender,
      'profession': profession,
      'profile_picture_path': profilePicturePath,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      name: user.name,
      email: user.email,
      phone: user.phone,
      password: user.password,
      gender: user.gender,
      profession: user.profession,
      profilePicturePath: user.profilePicturePath,
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
    );
  }
}
