import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/home/domain/entities/home_summary.dart';
import 'package:sparko/features/home/domain/repository/home_repository.dart';
import 'package:sparko/features/home/domain/usecases/get_home_summary_usecase.dart';
import 'package:sparko/features/home/presentation/cubit/home_cubit.dart';
import 'package:sparko/features/home/presentation/cubit/home_state.dart';

void main() {
  group('HomeCubit', () {
    late _HomeRepositoryFake repository;
    late GetHomeSummaryUseCase getHomeSummaryUseCase;
    late HomeCubit cubit;

    setUp(() {
      repository = _HomeRepositoryFake();
      getHomeSummaryUseCase = GetHomeSummaryUseCase(repository);
      cubit = HomeCubit(getHomeSummaryUseCase: getHomeSummaryUseCase);
    });

    tearDown(() {
      cubit.close();
    });

    test('initial state has HomeStatus.initial', () {
      expect(cubit.state.status, HomeStatus.initial);
      expect(cubit.state.summary, isNull);
      expect(cubit.state.errorMessage, isNull);
    });

    test('loadHomeSummary emits loading and success states with dynamic summary data', () async {
      const mockSummary = HomeSummary(
        traineeName: 'Ali Ahmed',
        photoUrl: '/url/to/photo',
        totalTasks: 4,
        inProgressTasks: 1,
        completedTasks: 3,
        progressPercentage: 75,
        spkId: 'SPK-999',
        cardStatus: 'Active',
        opportunityActionRoute: 'RestrictionModal',
      );
      repository.mockSummary = mockSummary;

      final emitted = <HomeState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadHomeSummary();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.length, 2);
      expect(emitted[0].status, HomeStatus.loading);
      expect(emitted[1].status, HomeStatus.success);
      expect(emitted[1].summary, mockSummary);
      expect(emitted[1].errorMessage, isNull);
    });

    test('loadHomeSummary emits loading and error states when repository throws AppException', () async {
      repository.shouldThrowError = true;
      repository.mockError = const ServerException('فشل الاتصال بالخادم');

      final emitted = <HomeState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadHomeSummary();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.length, 2);
      expect(emitted[0].status, HomeStatus.loading);
      expect(emitted[1].status, HomeStatus.error);
      expect(emitted[1].errorMessage, 'فشل الاتصال بالخادم');
    });

    test('loadHomeSummary emits loading and default error message on unexpected exceptions', () async {
      repository.shouldThrowError = true;
      repository.mockError = Exception('Unexpected failure');

      final emitted = <HomeState>[];
      final subscription = cubit.stream.listen(emitted.add);

      await cubit.loadHomeSummary();
      await pumpEventQueue();
      await subscription.cancel();

      expect(emitted.length, 2);
      expect(emitted[0].status, HomeStatus.loading);
      expect(emitted[1].status, HomeStatus.error);
      expect(emitted[1].errorMessage, 'حدث خطأ غير متوقع أثناء تحميل بيانات الصفحة الرئيسية.');
    });
  });
}

class _HomeRepositoryFake implements HomeRepository {
  late HomeSummary mockSummary;
  bool shouldThrowError = false;
  Object mockError = Exception('Generic error');

  @override
  Future<HomeSummary> getHomeSummary() async {
    if (shouldThrowError) {
      throw mockError;
    }
    return mockSummary;
  }
}
