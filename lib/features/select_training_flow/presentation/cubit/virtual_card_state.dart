import 'package:equatable/equatable.dart';
import 'package:sparko/features/select_training_flow/data/models/digital_card_models.dart';

enum VirtualCardStatus {
  initial,
  loading,
  loaded,
  uploadingPhoto,
  photoUploaded,
  error,
}

class VirtualCardState extends Equatable {
  const VirtualCardState({
    this.status = VirtualCardStatus.initial,
    this.card,
    this.message,
  });

  final VirtualCardStatus status;
  final DigitalCard? card;
  final String? message;

  VirtualCardState copyWith({
    VirtualCardStatus? status,
    DigitalCard? card,
    String? message,
    bool clearMessage = false,
  }) {
    return VirtualCardState(
      status: status ?? this.status,
      card: card ?? this.card,
      message: clearMessage ? null : message ?? this.message,
    );
  }

  @override
  List<Object?> get props => <Object?>[status, card, message];
}
