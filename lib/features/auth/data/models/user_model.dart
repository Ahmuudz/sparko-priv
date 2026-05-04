import '../../domain/entities/user.dart';

/// Data model for user payload mapping.
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    required super.phone,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      email: json['email'] as String? ?? '',
      phone: json['phone'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{'id': id, 'email': email, 'phone': phone};
  }
}
