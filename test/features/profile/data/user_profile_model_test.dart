import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/features/profile/data/models/user_profile_model.dart';

void main() {
  group('UserProfileModel', () {
    test('maps imageUrl to avatarUrl', () {
      final profile = UserProfileModel.fromJson(const <String, dynamic>{
        'name': 'أحمد سيد',
        'imageUrl': '/avatars/file.jpg',
      });

      expect(profile.fullName, 'أحمد سيد');
      expect(profile.avatarUrl, '/avatars/file.jpg');
    });
  });
}
