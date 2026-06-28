import 'package:sparko/features/home/data/datasource/home_remote_data_source.dart';
import 'package:sparko/features/home/domain/entities/home_summary.dart';
import 'package:sparko/features/home/domain/repository/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<HomeSummary> getHomeSummary() {
    return _remoteDataSource.getHomeSummary();
  }
}
