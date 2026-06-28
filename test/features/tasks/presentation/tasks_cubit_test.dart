import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/domain/entities/program_progress.dart';
import 'package:sparko/features/tasks/domain/repository/tasks_repository.dart';
import 'package:sparko/features/tasks/domain/usecases/get_programs_progress_usecase.dart';
import 'package:sparko/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/tasks_state.dart';

void main() {
  group('TasksCubit', () {
    late _TasksRepositoryFake repository;
    late GetProgramsProgressUseCase getProgramsProgressUseCase;
    late TasksCubit cubit;

    setUp(() {
      repository = _TasksRepositoryFake();
      getProgramsProgressUseCase = GetProgramsProgressUseCase(repository);
      cubit = TasksCubit(getProgramsProgressUseCase: getProgramsProgressUseCase);
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has TasksStatus.initial', () {
      expect(cubit.state.status, TasksStatus.initial);
      expect(cubit.state.programsProgress, isEmpty);
      expect(cubit.state.errorMessage, isNull);
    });

    test('loadProgramsProgress emits loading and success states with dynamic programs', () async {
      final mockProgress = [
        const ProgramProgress(
          programId: '1',
          programName: 'Flutter 101',
          duration: '4 hours',
          progressPercentage: 20,
        ),
      ];
      repository.mockProgramsProgress = mockProgress;

      final emitted = <TasksState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadProgramsProgress();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.length, 2);
      expect(emitted[0].status, TasksStatus.loading);
      expect(emitted[1].status, TasksStatus.success);
      expect(emitted[1].programsProgress, mockProgress);
      expect(emitted[1].errorMessage, isNull);
    });

    test('loadProgramsProgress emits loading and error states when repository throws AppException', () async {
      repository.shouldThrowError = true;
      repository.mockError = const ServerException('خطأ في الخادم');

      final emitted = <TasksState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadProgramsProgress();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.length, 2);
      expect(emitted[0].status, TasksStatus.loading);
      expect(emitted[1].status, TasksStatus.error);
      expect(emitted[1].errorMessage, 'خطأ في الخادم');
    });

    test('loadProgramsProgress emits loading and default error message on unexpected exceptions', () async {
      repository.shouldThrowError = true;
      repository.mockError = Exception('Unexpected failure');

      final emitted = <TasksState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadProgramsProgress();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.length, 2);
      expect(emitted[0].status, TasksStatus.loading);
      expect(emitted[1].status, TasksStatus.error);
      expect(emitted[1].errorMessage, 'حدث خطأ غير متوقع أثناء تحميل تقدم البرامج.');
    });
  });
}

class _TasksRepositoryFake implements TasksRepository {
  List<ProgramProgress> mockProgramsProgress = [];
  bool shouldThrowError = false;
  Object mockError = Exception('Generic error');

  @override
  Future<List<ProgramProgress>> getProgramsProgress() async {
    if (shouldThrowError) {
      throw mockError;
    }
    return mockProgramsProgress;
  }

  @override
  Future<List<String>> getHistoryDays(String programId) {
    throw UnimplementedError();
  }

  @override
  Future<TaskDetailsResponse> getTaskDetails(String taskId) {
    throw UnimplementedError();
  }

  @override
  Future<TimelineResponse> getTimeline({required String programId, required String targetDate}) {
    throw UnimplementedError();
  }

  @override
  Future<void> submitTask({required String taskId, required String notes, required List<PlatformFile> files}) {
    throw UnimplementedError();
  }
}
