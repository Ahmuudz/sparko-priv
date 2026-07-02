import 'package:file_picker/file_picker.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';
import 'package:sparko/features/profile/data/models/support_ticket_models.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';
import 'package:sparko/features/profile/domain/repository/profile_repository.dart';

class GetCurrentProfileUseCase {
  const GetCurrentProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Future<UserProfile> call() {
    return _repository.getCurrentProfile();
  }
}

class UpdateProfileLanguageUseCase {
  const UpdateProfileLanguageUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call(String languageCode) {
    return _repository.updateLanguage(languageCode);
  }
}

class UploadProfileAvatarUseCase {
  const UploadProfileAvatarUseCase(this._repository);

  final ProfileRepository _repository;

  Future<String> call(PlatformFile file) {
    return _repository.uploadAvatar(file);
  }
}

class UpdateProfileDetailsUseCase {
  const UpdateProfileDetailsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call(Map<String, dynamic> body) {
    return _repository.updateDetails(body);
  }
}

class UpdateProfileNotificationsUseCase {
  const UpdateProfileNotificationsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call(bool isNotificationEnabled) {
    return _repository.updateNotifications(isNotificationEnabled);
  }
}

class UpdateProfilePrivacyUseCase {
  const UpdateProfilePrivacyUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
  }) {
    return _repository.updatePrivacy(
      isIdentityHidden: isIdentityHidden,
      allowPhotosInFinalReport: allowPhotosInFinalReport,
    );
  }
}

class GetSupportTicketsUseCase {
  const GetSupportTicketsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<List<SupportTicketModel>> call() {
    return _repository.getSupportTickets();
  }
}

class GetSupportTicketDetailsUseCase {
  const GetSupportTicketDetailsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<SupportTicketModel> call(String id) {
    return _repository.getSupportTicketDetails(id);
  }
}

class CreateSupportTicketUseCase {
  const CreateSupportTicketUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call({
    required String type,
    required String description,
    PlatformFile? attachment,
  }) {
    return _repository.createSupportTicket(
      type: type,
      description: description,
      attachment: attachment,
    );
  }
}

class GetChatHistoryUseCase {
  const GetChatHistoryUseCase(this._repository);

  final ProfileRepository _repository;

  Future<List<ChatMessageModel>> call(String roomId) {
    return _repository.getChatHistory(roomId);
  }
}

class SendChatMessageUseCase {
  const SendChatMessageUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call({required String roomId, required String messageText}) {
    return _repository.sendChatMessage(roomId, messageText);
  }
}

