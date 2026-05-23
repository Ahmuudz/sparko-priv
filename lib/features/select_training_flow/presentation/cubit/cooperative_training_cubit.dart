import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cooperative_training_state.dart';

class CooperativeTrainingCubit extends Cubit<CooperativeTrainingState> {
  CooperativeTrainingCubit() : super(const CooperativeTrainingState());

  static const List<String> specializationOptions = <String>[
    'إدارة الأعمال',
    'تقنية المعلومات',
    'العلوم الصحية',
    'الهندسة',
  ];

  static const List<String> scopeOptions = <String>[
    'في جميع مدن الدولة',
    'في مدينة محددة',
    'عن بُعد',
  ];

  static const List<String> allowedUploadExtensions = <String>[
    'jpg',
    'jpeg',
    'png',
    'pdf',
    'doc',
    'docx',
  ];

  void selectSpecialization(String specialization) {
    emit(state.copyWith(selectedSpecialization: specialization));
  }

  void selectScope(String scope) {
    emit(state.copyWith(selectedScope: scope));
  }

  void selectDuration(int index) {
    emit(state.copyWith(selectedDurationIndex: index));
  }

  void selectStartDate(DateTime date) {
    emit(state.copyWith(selectedStartDate: date));
  }

  Future<void> pickDocument({required int index}) async {
    final FilePickerResult? result = await FilePicker.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: allowedUploadExtensions,
    );

    final String? fileName = _extractAllowedFileName(result);

    if (fileName == null || fileName.isEmpty) {
      return;
    }

    selectDocumentName(index, fileName);
  }

  String? _extractAllowedFileName(FilePickerResult? result) {
    return _extractNameFromResult(result, allowedUploadExtensions);
  }

  String? _extractNameFromResult(
    FilePickerResult? result,
    List<String> allowedExtensions,
  ) {
    if (result == null || result.files.isEmpty) {
      return null;
    }

    final PlatformFile file = result.files.first;
    final String extension = (file.extension ?? _extensionFromName(file.name))
        .toLowerCase();

    if (!allowedExtensions.contains(extension)) {
      return null;
    }

    return file.name;
  }

  String _extensionFromName(String name) {
    final int dotIndex = name.lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == name.length - 1) {
      return '';
    }

    return name.substring(dotIndex + 1);
  }

  void selectDocumentName(int index, String name) {
    switch (index) {
      case 1:
        emit(state.copyWith(documentOneName: name));
        break;
      case 2:
        emit(state.copyWith(documentTwoName: name));
        break;
      case 3:
        emit(state.copyWith(documentThreeName: name));
        break;
    }
  }
}
