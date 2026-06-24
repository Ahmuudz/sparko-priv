import 'package:equatable/equatable.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';

enum ProfileStatus { initial, loading, success, saving, error }

class ProfileState extends Equatable {
  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.message,
    this.isLoggingOut = false,
  });

  final ProfileStatus status;
  final UserProfile? profile;
  final String? message;
  final bool isLoggingOut;

  bool get isLoading => status == ProfileStatus.loading;
  bool get isSaving => status == ProfileStatus.saving;

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    String? message,
    bool clearMessage = false,
    bool? isLoggingOut,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      message: clearMessage ? null : message ?? this.message,
      isLoggingOut: isLoggingOut ?? this.isLoggingOut,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, profile, message, isLoggingOut];
}
