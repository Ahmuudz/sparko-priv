import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/profile/domain/usecases/profile_usecases.dart';
import 'create_ticket_state.dart';

class CreateTicketCubit extends Cubit<CreateTicketState> {
  CreateTicketCubit({
    required CreateSupportTicketUseCase createSupportTicketUseCase,
  }) : _createSupportTicketUseCase = createSupportTicketUseCase,
       super(const CreateTicketState());

  final CreateSupportTicketUseCase _createSupportTicketUseCase;

  static const List<String> allowedUploadExtensions = <String>[
    'jpg',
    'jpeg',
    'png',
    'pdf',
    'doc',
    'docx',
  ];

  void selectTicketType(String type) {
    emit(state.copyWith(ticketType: type, typeError: null));
  }

  void updateDescription(String desc) {
    emit(state.copyWith(description: desc, descriptionError: null));
  }

  Future<void> pickAttachment() async {
    try {
      final FilePickerResult? result = await FilePicker.pickFiles(
        allowMultiple: false,
        type: FileType.custom,
        allowedExtensions: allowedUploadExtensions,
      );

      if (result != null && result.files.isNotEmpty) {
        final PlatformFile file = result.files.first;
        emit(
          state.copyWith(
            attachmentName: file.name,
            attachmentPath: file.path,
            attachment: file,
          ),
        );
      }
    } catch (e) {
      emit(state.copyWith(errorMessage: 'فشل اختيار الملف: $e'));
    }
  }

  void removeAttachment() {
    emit(state.copyWith(clearAttachment: true));
  }

  bool validate() {
    bool isValid = true;
    String? typeError;
    String? descError;

    if (state.ticketType.isEmpty) {
      typeError = 'يرجى اختيار نوع التذكرة';
      isValid = false;
    }

    if (state.description.trim().isEmpty) {
      descError = 'يرجى كتابة الوصف';
      isValid = false;
    }

    emit(state.copyWith(typeError: typeError, descriptionError: descError));

    return isValid;
  }

  Future<void> submitTicket() async {
    if (!validate()) return;

    emit(state.copyWith(status: CreateTicketStatus.loading));

    try {
      await _createSupportTicketUseCase(
        type: _typeValue(state.ticketType),
        description: state.description.trim(),
        attachment: state.attachment,
      );
      emit(state.copyWith(status: CreateTicketStatus.success));
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: CreateTicketStatus.failure,
          errorMessage: error.message,
        ),
      );
    } on Exception catch (error) {
      emit(
        state.copyWith(
          status: CreateTicketStatus.failure,
          errorMessage: error.toString(),
        ),
      );
    }
  }

  String _typeValue(String type) {
    switch (type) {
      case 'تذكرة تعديل بيانات':
      case 'Edit Data Ticket':
        return '2';
      case 'تذكرة احتاج مساعدة':
      case 'Need Help Ticket':
      default:
        return '1';
    }
  }
}
