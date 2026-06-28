import 'dart:convert';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';
import 'package:sparko/features/home/data/datasource/home_api_service.dart';
import 'package:sparko/features/home/data/models/home_summary_model.dart';

abstract class HomeRemoteDataSource {
  Future<HomeSummaryModel> getHomeSummary();
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._apiService);

  final HomeApiService _apiService;

  @override
  Future<HomeSummaryModel> getHomeSummary() async {
    try {
      final response = await _apiService.getHomeSummary();
      final body = _normalizeResponseData(response.data);
      if (body is! Map<String, dynamic>) {
        throw const ServerException('Unexpected response format');
      }

      final envelope = ApiResponseModel.fromJsonMap(
        body,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();

      final data = envelope.data;
      if (data == null) {
        throw const ServerException('Empty home summary payload');
      }

      return HomeSummaryModel.fromJson(data);
    } on Exception catch (error) {
      if (error is AppException) rethrow;
      throw ServerException(error.toString());
    }
  }

  dynamic _normalizeResponseData(dynamic data) {
    if (data is String) {
      return jsonDecode(data);
    }
    return data;
  }
}
