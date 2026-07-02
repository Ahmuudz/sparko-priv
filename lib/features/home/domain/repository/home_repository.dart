import 'package:sparko/features/home/domain/entities/home_summary.dart';

abstract class HomeRepository {
  Future<HomeSummary> getHomeSummary();
}
