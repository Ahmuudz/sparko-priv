import 'package:sparko/features/home/domain/entities/home_summary.dart';
import 'package:sparko/features/home/domain/repository/home_repository.dart';

class GetHomeSummaryUseCase {
  const GetHomeSummaryUseCase(this._repository);

  final HomeRepository _repository;

  Future<HomeSummary> call() {
    return _repository.getHomeSummary();
  }
}
