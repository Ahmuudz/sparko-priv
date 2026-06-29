import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/digital_card_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'virtual_card_state.dart';

class VirtualCardCubit extends Cubit<VirtualCardState> {
  VirtualCardCubit({
    required GetDigitalCardUseCase getDigitalCardUseCase,
    required UploadDigitalCardPhotoUseCase uploadPhotoUseCase,
  })  : _getDigitalCardUseCase = getDigitalCardUseCase,
        _uploadPhotoUseCase = uploadPhotoUseCase,
        super(const VirtualCardState());

  final GetDigitalCardUseCase _getDigitalCardUseCase;
  final UploadDigitalCardPhotoUseCase _uploadPhotoUseCase;

  Future<void> loadCard() async {
    emit(
      state.copyWith(status: VirtualCardStatus.loading, clearMessage: true),
    );
    try {
      final card = await _getDigitalCardUseCase();
      emit(
        state.copyWith(status: VirtualCardStatus.loaded, card: card),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: VirtualCardStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: VirtualCardStatus.error,
          message: 'تعذر تحميل بيانات البطاقة.',
        ),
      );
    }
  }

  Future<void> uploadPhoto(PlatformFile photo) async {
    emit(
      state.copyWith(
        status: VirtualCardStatus.uploadingPhoto,
        clearMessage: true,
      ),
    );
    try {
      final newPhotoUrl = await _uploadPhotoUseCase(photo);
      final currentCard = state.card;
      if (currentCard != null) {
        emit(
          state.copyWith(
            status: VirtualCardStatus.photoUploaded,
            card: DigitalCard(
              spkId: currentCard.spkId,
              traineeName: currentCard.traineeName,
              photoUrl: newPhotoUrl,
              organizationName: currentCard.organizationName,
              roleTitle: currentCard.roleTitle,
              status: currentCard.status,
              classification: currentCard.classification,
              verificationUrl: currentCard.verificationUrl,
            ),
          ),
        );
      } else {
        // Re-fetch full card data after photo upload
        await loadCard();
      }
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: VirtualCardStatus.error,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: VirtualCardStatus.error,
          message: 'تعذر رفع الصورة.',
        ),
      );
    }
  }
}
