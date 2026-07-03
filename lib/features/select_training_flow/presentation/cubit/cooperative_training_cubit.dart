import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';

import 'cooperative_training_state.dart';

class CooperativeTrainingCubit extends Cubit<CooperativeTrainingState> {
  CooperativeTrainingCubit({
    required UploadTrainingDocumentUseCase uploadDocumentUseCase,
    required ValidateTrainingDurationUseCase validateDurationUseCase,
    required GetAvailableProgramsUseCase getAvailableProgramsUseCase,
  }) : _uploadDocumentUseCase = uploadDocumentUseCase,
       _validateDurationUseCase = validateDurationUseCase,
       _getAvailableProgramsUseCase = getAvailableProgramsUseCase,
       super(const CooperativeTrainingState());

  final UploadTrainingDocumentUseCase _uploadDocumentUseCase;
  final ValidateTrainingDurationUseCase _validateDurationUseCase;
  final GetAvailableProgramsUseCase _getAvailableProgramsUseCase;

  static const List<String> specializationOptions = <String>[
    // إدارة الأعمال
    'إدارة أعمال',
    'إدارة عامة',
    'إدارة مالية',
    'محاسبة',
    'تسويق',
    'موارد بشرية',
    'نظم معلومات إدارية',
    'تأمين',
    'اقتصاد',
    'تمويل واستثمار',
    // علوم الحاسب والتقنية
    'علوم الحاسب',
    'تقنية المعلومات',
    'هندسة البرمجيات',
    'نظم المعلومات',
    'الأمن السيبراني',
    'الذكاء الاصطناعي',
    'علم البيانات',
    'الشبكات',
    'الحوسبة السحابية',
    // الهندسة
    'الهندسة المدنية',
    'الهندسة المعمارية',
    'الهندسة الكهربائية',
    'الهندسة الميكانيكية',
    'الهندسة الصناعية',
    'الهندسة الكيميائية',
    'هندسة البترول',
    'هندسة الطاقة',
    // الصحة والطب
    'طب وجراحة',
    'طب الأسنان',
    'صيدلة',
    'تمريض',
    'علوم المختبرات الطبية',
    'الأشعة',
    'العلاج الطبيعي',
    'الصحة العامة',
    'التغذية السريرية',
    // التعليم والعلوم الإنسانية
    'تربية عامة',
    'تعليم ابتدائي',
    'تعليم خاص',
    'تقنيات التعليم',
    'إدارة تعليمية',
    'مناهج وطرق تدريس',
    'علم النفس',
    'علم الاجتماع',
    'الخدمة الاجتماعية',
    // الإعلام والتواصل
    'الإعلام',
    'العلاقات العامة',
    'الصحافة',
    'إعلام رقمي',
    'صناعة المحتوى',
    'تسويق رقمي',
    'إنتاج إعلامي',
    // العلوم الاجتماعية والإنسانية
    'التاريخ',
    'الجغرافيا',
    // القانون والشريعة
    'قانون',
    'شريعة',
    'أنظمة',
    'دراسات قانونية',
    // اللغات
    'لغة إنجليزية',
    'ترجمة',
    'لغة عربية',
    'لغات أجنبية',
    // التصميم والفنون
    'تصميم جرافيك',
    'تصميم داخلي',
    'تصميم أزياء',
    'فنون بصرية',
    'وسائط رقمية',
    // السياحة والضيافة
    'إدارة سياحة',
    'إدارة فنادق',
    'ضيافة',
    'إرشاد سياحي',
    // العلوم الطبيعية والزراعة
    'رياضيات',
    'فيزياء',
    'كيمياء',
    'أحياء',
    'علوم زراعية',
    'إنتاج نباتي',
    'إنتاج حيواني',
    'علوم بيئية',
    // أخرى
    'أخرى',
  ];

  static const List<String> scopeOptions = <String>[
    'في جميع مدن الدولة',
    'في مدينة محددة',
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
    final duration = ProgramDuration.values[index];
    emit(state.copyWith(selectedDuration: duration));
  }

  void selectStartDate(DateTime date) {
    emit(state.copyWith(selectedStartDate: date));
  }

  Future<void> pickDocument({
    required TrainingDocumentType documentType,
  }) async {
    final result = await FilePicker.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: allowedUploadExtensions,
      withData: true,
    );
    final file = _extractAllowedFile(result);
    if (file == null) {
      return;
    }

    emit(
      state.copyWith(
        status: CooperativeTrainingStatus.uploadingDocument,
        uploadingDocumentType: documentType,
        clearFailedDocumentType: true,
        clearMessage: true,
      ),
    );
    try {
      final document = await _uploadDocumentUseCase(
        documentType: documentType,
        file: file,
      );
      final documents = Map<TrainingDocumentType, UploadedTrainingDocument>.of(
        state.documents,
      );
      documents[documentType] = document;
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.initial,
          documents: documents,
          clearUploadingDocumentType: true,
        ),
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          failedDocumentType: documentType,
          clearUploadingDocumentType: true,
          message: error.message,
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          failedDocumentType: documentType,
          clearUploadingDocumentType: true,
          message: 'تعذر رفع الملف، يرجى المحاولة مرة أخرى.',
        ),
      );
    }
  }

  Future<DurationValidationResult?> validateDuration({
    required TrainingProgramType programType,
  }) async {
    final specialization = state.selectedSpecialization;
    if (specialization == null || state.selectedScope == null) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          message: 'يرجى إكمال بيانات التدريب أولاً.',
        ),
      );
      return null;
    }
    if (!state.hasRequiredDocuments) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          message: 'يرجى رفع جميع المستندات المطلوبة.',
        ),
      );
      return null;
    }

    emit(
      state.copyWith(
        status: CooperativeTrainingStatus.validatingDuration,
        clearDurationAlternative: true,
        clearMessage: true,
      ),
    );
    try {
      final result = await _validateDurationUseCase(
        programType: programType,
        specialization: specialization,
        requestedDuration: state.selectedDuration,
      );
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.initial,
          durationAlternative: result.requiresAlternative ? result : null,
        ),
      );
      return result;
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          message: error.message,
        ),
      );
      return null;
    } catch (_) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          message: 'تعذر التحقق من مدة التدريب.',
        ),
      );
      return null;
    }
  }

  Future<TrainingOpportunitiesArgs?> loadPrograms({
    required TrainingProgramType programType,
    ProgramDuration? durationOverride,
  }) async {
    final specialization = state.selectedSpecialization;
    final selectedScope = state.selectedScope;
    if (specialization == null || selectedScope == null) {
      return null;
    }
    final duration = durationOverride ?? state.selectedDuration;
    emit(
      state.copyWith(
        status: CooperativeTrainingStatus.loadingPrograms,
        selectedDuration: duration,
        clearDurationAlternative: true,
        clearMessage: true,
      ),
    );
    try {
      final page = await _getAvailableProgramsUseCase(
        programType: programType,
        specialization: specialization,
        duration: duration,
      );
      final draft = TrainingApplicationDraft(
        programType: programType,
        specialization: specialization,
        geographicScope: _scopeFromLabel(selectedScope),
        duration: duration,
        documents: state.documents.values.toList(growable: false),
      );
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.readyForPrograms,
          selectedDuration: duration,
          availablePrograms: page.items,
        ),
      );
      return TrainingOpportunitiesArgs(
        draft: draft,
        initialPrograms: page.items,
      );
    } on AppException catch (error) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          message: error.message,
        ),
      );
      return null;
    } catch (_) {
      emit(
        state.copyWith(
          status: CooperativeTrainingStatus.error,
          message: 'تعذر تحميل البرامج المتاحة.',
        ),
      );
      return null;
    }
  }

  GeographicScope _scopeFromLabel(String label) {
    if (label == scopeOptions.first) {
      return GeographicScope.allCities;
    }
    return GeographicScope.myCity;
  }

  PlatformFile? _extractAllowedFile(FilePickerResult? result) {
    if (result == null || result.files.isEmpty) {
      return null;
    }
    final file = result.files.first;
    final extension = (file.extension ?? _extensionFromName(file.name))
        .toLowerCase();
    if (!allowedUploadExtensions.contains(extension)) {
      return null;
    }
    return file;
  }

  String _extensionFromName(String name) {
    final dotIndex = name.lastIndexOf('.');
    if (dotIndex == -1 || dotIndex == name.length - 1) {
      return '';
    }
    return name.substring(dotIndex + 1);
  }
}
