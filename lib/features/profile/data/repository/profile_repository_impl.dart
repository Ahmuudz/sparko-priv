import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/profile/data/datasource/profile_remote_data_source.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';
import 'package:sparko/features/profile/data/models/support_ticket_models.dart';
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

  @override
  Future<List<SupportTicketModel>> getSupportTickets() {
    return _remoteDataSource.getSupportTickets();
  }

  @override
  Future<SupportTicketModel> getSupportTicketDetails(String id) {
    return _remoteDataSource.getSupportTicketDetails(id);
  }

  @override
  Future<void> createSupportTicket({
    required String type,
    required String description,
    PlatformFile? attachment,
  }) {
    return _remoteDataSource.createSupportTicket(
      type: type,
      description: description,
      attachment: attachment,
    );
  }

  @override
  Future<List<ChatMessageModel>> getChatHistory(String roomId) {
    return _remoteDataSource.getChatHistory(roomId);
  }

  @override
  Future<void> sendChatMessage(String roomId, String messageText) {
    return _remoteDataSource.sendChatMessage(roomId, messageText);
  }
}
