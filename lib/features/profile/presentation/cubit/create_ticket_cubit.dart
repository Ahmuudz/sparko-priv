import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'create_ticket_state.dart';

class CreateTicketCubit extends Cubit<CreateTicketState> {
  CreateTicketCubit() : super(const CreateTicketState());

  static const List<String> allowedUploadExtensions = <String>[
    'jpg',
    'jpeg',
    'png',
    'pdf',
    'doc',
    'docx',
  ];

  void selectTicketType(String type) {
    emit(state.copyWith(
      ticketType: type,
      typeError: null,
    ));
  }

  void updateDescription(String desc) {
    emit(state.copyWith(
      description: desc,
      descriptionError: null,
    ));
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
        emit(state.copyWith(
          attachmentName: file.name,
          attachmentPath: file.path,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        errorMessage: 'فشل اختيار الملف: $e',
      ));
    }
  }

  void removeAttachment() {
    emit(state.copyWith(
      attachmentName: null,
      attachmentPath: null,
    ));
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

    emit(state.copyWith(
      typeError: typeError,
      descriptionError: descError,
    ));

    return isValid;
  }

  Future<void> submitTicket() async {
    if (!validate()) return;

    emit(state.copyWith(status: CreateTicketStatus.loading));

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    emit(state.copyWith(status: CreateTicketStatus.success));
  }
}
