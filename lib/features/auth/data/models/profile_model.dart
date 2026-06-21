import 'package:sparko/core/error/exceptions.dart';

class ProfileModel {
  const ProfileModel({required this.isFirstTimeLogin});

  final bool isFirstTimeLogin;

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final isFirstTimeLogin = json['isFirstTimeLogin'];
    if (isFirstTimeLogin is bool) {
      return ProfileModel(isFirstTimeLogin: isFirstTimeLogin);
    }
    throw const ServerException('Missing profile completion status');
  }
}
