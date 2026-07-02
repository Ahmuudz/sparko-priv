import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';
import 'package:sparko/features/profile/data/models/support_ticket_models.dart';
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

  Future<List<SupportTicketModel>> getSupportTickets();

  Future<SupportTicketModel> getSupportTicketDetails(String id);

  Future<void> createSupportTicket({
    required String type,
    required String description,
    PlatformFile? attachment,
  });

  Future<List<ChatMessageModel>> getChatHistory(String roomId);

  Future<void> sendChatMessage(String roomId, String messageText);
}
