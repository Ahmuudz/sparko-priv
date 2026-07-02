import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/features/alerts/presentation/cubit/alerts_cubit.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/domain/usecases/logout_usecase.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit({
    required GetCurrentProfileUseCase getCurrentProfileUseCase,
    required UpdateProfileLanguageUseCase updateLanguageUseCase,
    required UploadProfileAvatarUseCase uploadAvatarUseCase,
    required UpdateProfileDetailsUseCase updateDetailsUseCase,
    required UpdateProfileNotificationsUseCase updateNotificationsUseCase,
    required UpdateProfilePrivacyUseCase updatePrivacyUseCase,
    required LogoutUseCase logoutUseCase,
    required AlertsCubit alertsCubit,
  }) : _getCurrentProfileUseCase = getCurrentProfileUseCase,
       _updateLanguageUseCase = updateLanguageUseCase,
       _uploadAvatarUseCase = uploadAvatarUseCase,
       _updateDetailsUseCase = updateDetailsUseCase,
       _updateNotificationsUseCase = updateNotificationsUseCase,
       _updatePrivacyUseCase = updatePrivacyUseCase,
       _logoutUseCase = logoutUseCase,
       _alertsCubit = alertsCubit,
       super(const ProfileState());

  final GetCurrentProfileUseCase _getCurrentProfileUseCase;
  final UpdateProfileLanguageUseCase _updateLanguageUseCase;
  final UploadProfileAvatarUseCase _uploadAvatarUseCase;
  final UpdateProfileDetailsUseCase _updateDetailsUseCase;
  final UpdateProfileNotificationsUseCase _updateNotificationsUseCase;
  final UpdateProfilePrivacyUseCase _updatePrivacyUseCase;
  final LogoutUseCase _logoutUseCase;
  final AlertsCubit _alertsCubit;

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading, clearMessage: true));
    try {
      final profile = await _getCurrentProfileUseCase();
      emit(
        state.copyWith(
          status: ProfileStatus.success,
          profile: profile,
          clearMessage: true,
        ),
      );
    } on AppException catch (error) {
      emit(state.copyWith(status: ProfileStatus.error, message: error.message));
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfileStatus.error,
          message: AppStrings.genericError,
        ),
      );
    }
  }

  Future<bool> updateLanguage(String languageCode) async {
    return _save(() async {
      await _updateLanguageUseCase(languageCode);
      final profile = (state.profile ?? const UserProfile()).copyWith(
        languageCode: languageCode,
      );
      emit(state.copyWith(status: ProfileStatus.success, profile: profile));
    });
  }

  Future<bool> uploadAvatar(PlatformFile file) async {
    return _save(() async {
      final uploadedAvatarUrl = await _uploadAvatarUseCase(file);
      UserProfile profile;

      try {
        final refreshedProfile = await _getCurrentProfileUseCase();
        profile = refreshedProfile.avatarUrl?.trim().isNotEmpty == true
            ? refreshedProfile
            : refreshedProfile.copyWith(avatarUrl: uploadedAvatarUrl);
      } catch (_) {
        profile = (state.profile ?? const UserProfile()).copyWith(
          avatarUrl: uploadedAvatarUrl,
        );
      }

      emit(state.copyWith(status: ProfileStatus.success, profile: profile));
    });
  }

  Future<bool> updateDetails({
    required String fullName,
    required String nationalId,
    required String phoneNumber,
    required String email,
    required String country,
    required String city,
    required String classification,
    required String affiliationEntity,
    required String studySpecialization,
    required String interestedMajor,
  }) async {
    return _save(() async {
      final body = <String, dynamic>{
        'fullName': fullName,
        'name': fullName,
        'userName': fullName,
        'nationalId': nationalId,
        'phoneNumber': phoneNumber,
        'email': email,
        'country': country,
        'city': city,
        'classification': classification,
        'affiliationEntity': affiliationEntity,
        'studySpecialization': studySpecialization,
        'interestedMajor': interestedMajor,
      };
      await _updateDetailsUseCase(body);
      final profile = (state.profile ?? const UserProfile()).copyWith(
        fullName: fullName,
        nationalId: nationalId,
        phoneNumber: phoneNumber,
        email: email,
        country: country,
        city: city,
        classification: classification,
        affiliationEntity: affiliationEntity,
        studySpecialization: studySpecialization,
        interestedMajor: interestedMajor,
      );
      emit(state.copyWith(status: ProfileStatus.success, profile: profile));
    });
  }

  Future<bool> updateNotifications(bool isNotificationEnabled) async {
    final previousProfile = state.profile ?? const UserProfile();
    final nextProfile = previousProfile.copyWith(
      isNotificationEnabled: isNotificationEnabled,
    );
    emit(state.copyWith(status: ProfileStatus.saving, profile: nextProfile));
    try {
      await _updateNotificationsUseCase(isNotificationEnabled);
      emit(state.copyWith(status: ProfileStatus.success, clearMessage: true));
      return true;
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.error,
          profile: previousProfile,
          message: error.message,
        ),
      );
      return false;
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfileStatus.error,
          profile: previousProfile,
          message: AppStrings.genericError,
        ),
      );
      return false;
    }
  }

  Future<bool> updatePrivacy({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
  }) async {
    final previousProfile = state.profile ?? const UserProfile();
    final nextProfile = previousProfile.copyWith(
      isIdentityHidden: isIdentityHidden,
      allowPhotosInFinalReport: allowPhotosInFinalReport,
    );
    emit(state.copyWith(status: ProfileStatus.saving, profile: nextProfile));
    try {
      await _updatePrivacyUseCase(
        isIdentityHidden: isIdentityHidden,
        allowPhotosInFinalReport: allowPhotosInFinalReport,
      );
      emit(state.copyWith(status: ProfileStatus.success, clearMessage: true));
      return true;
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: ProfileStatus.error,
          profile: previousProfile,
          message: error.message,
        ),
      );
      return false;
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfileStatus.error,
          profile: previousProfile,
          message: AppStrings.genericError,
        ),
      );
      return false;
    }
  }

  Future<void> logout() async {
    emit(state.copyWith(isLoggingOut: true, clearMessage: true));
    try {
      await _alertsCubit.shutdownSession();
      await _logoutUseCase();
    } catch (_) {
      // Local auth cleanup happens in the data source even if the server fails.
    }
    emit(const ProfileState(status: ProfileStatus.initial));
  }

  Future<bool> _save(Future<void> Function() action) async {
    emit(state.copyWith(status: ProfileStatus.saving, clearMessage: true));
    try {
      await action();
      return true;
    } on AppException catch (error) {
      emit(state.copyWith(status: ProfileStatus.error, message: error.message));
      return false;
    } catch (_) {
      emit(
        state.copyWith(
          status: ProfileStatus.error,
          message: AppStrings.genericError,
        ),
      );
      return false;
    }
  }
}
