import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/profile/data/datasource/profile_remote_data_source.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';
import 'package:sparko/features/profile/domain/repository/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl(this._remoteDataSource);

  final ProfileRemoteDataSource _remoteDataSource;

  @override
  Future<UserProfile> getCurrentProfile() {
    return _remoteDataSource.getCurrentProfile();
  }

  @override
  Future<void> updateLanguage(String languageCode) {
    return _remoteDataSource.updateLanguage(languageCode);
  }

  @override
  Future<String> uploadAvatar(PlatformFile file) {
    return _remoteDataSource.uploadAvatar(file);
  }

  @override
  Future<void> updateDetails(Map<String, dynamic> body) {
    return _remoteDataSource.updateDetails(body);
  }

  @override
  Future<void> updateNotifications(bool isNotificationEnabled) {
    return _remoteDataSource.updateNotifications(isNotificationEnabled);
  }

  @override
  Future<void> updatePrivacy({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
  }) {
    return _remoteDataSource.updatePrivacy(
      isIdentityHidden: isIdentityHidden,
      allowPhotosInFinalReport: allowPhotosInFinalReport,
    );
  }
}
