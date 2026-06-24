import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';

abstract class ProfileRepository {
  Future<UserProfile> getCurrentProfile();

  Future<void> updateLanguage(String languageCode);

  Future<String> uploadAvatar(PlatformFile file);

  Future<void> updateDetails(Map<String, dynamic> body);

  Future<void> updateNotifications(bool isNotificationEnabled);

  Future<void> updatePrivacy({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
  });
}
