import 'package:equatable/equatable.dart';

/// Domain entity for authenticated user identity.
class User extends Equatable {
  const User({required this.id, required this.email, required this.phone, required this.nationalId, required this.password});

  final String id;
  final String email;
  final String phone;
  final String nationalId;
  final String password;

  @override
  List<Object?> get props => <Object?>[id, email, phone, nationalId, password];
}
