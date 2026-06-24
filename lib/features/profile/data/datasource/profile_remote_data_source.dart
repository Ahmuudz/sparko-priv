import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';
import 'package:sparko/features/profile/data/datasource/profile_api_service.dart';
import 'package:sparko/features/profile/data/models/user_profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<UserProfileModel> getCurrentProfile();

  Future<void> updateLanguage(String languageCode);

  Future<String> uploadAvatar(PlatformFile file);

  Future<void> updateDetails(Map<String, dynamic> body);

  Future<void> updateNotifications(bool isNotificationEnabled);

  Future<void> updatePrivacy({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
  });
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  const ProfileRemoteDataSourceImpl(this._apiService);

  final ProfileApiService _apiService;

  @override
  Future<UserProfileModel> getCurrentProfile() async {
    final response = await _request(_apiService.getCurrentProfile);
    final data = _requireData(response, 'Empty profile payload');
    return UserProfileModel.fromJson(data);
  }

  @override
  Future<void> updateLanguage(String languageCode) async {
    await _requestBool(
      () => _apiService.updateLanguage(<String, dynamic>{
        'languageCode': languageCode,
      }),
    );
  }

  @override
  Future<String> uploadAvatar(PlatformFile file) async {
    final response = await _requestString(
      () => _apiService.uploadAvatar(_multipartFile(file)),
    );
    final avatarUrl = response.data;
    if (avatarUrl == null || avatarUrl.isEmpty) {
      throw const ServerException('Missing uploaded profile image url');
    }
    return avatarUrl;
  }

  @override
  Future<void> updateDetails(Map<String, dynamic> body) async {
    await _requestBool(() => _apiService.updateDetails(body));
  }

  @override
  Future<void> updateNotifications(bool isNotificationEnabled) async {
    await _requestBool(
      () => _apiService.updateNotifications(<String, dynamic>{
        'isNotificationEnabled': isNotificationEnabled,
      }),
    );
  }

  @override
  Future<void> updatePrivacy({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
  }) async {
    await _requestBool(
      () => _apiService.updatePrivacy(<String, dynamic>{
        'isIdentityHidden': isIdentityHidden,
        'allowPhotosInFinalReport': allowPhotosInFinalReport,
      }),
    );
  }

  Future<ApiResponseModel<Map<String, dynamic>>> _request(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final envelope = ApiResponseModel.fromJsonMap(
        response.data,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      return envelope;
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) {
        throw mappedError;
      }
      rethrow;
    }
  }

  Future<ApiResponseModel<bool>> _requestBool(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final envelope = ApiResponseModel.fromJsonBool(
        response.data,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      return envelope;
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) {
        throw mappedError;
      }
      rethrow;
    }
  }

  Future<ApiResponseModel<String>> _requestString(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final envelope = ApiResponseModel.fromJsonString(
        response.data,
        httpStatus: response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      return envelope;
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) {
        throw mappedError;
      }
      rethrow;
    }
  }

  Map<String, dynamic> _requireData(
    ApiResponseModel<Map<String, dynamic>> response,
    String message,
  ) {
    final data = response.data;
    if (data == null) {
      throw ServerException(message);
    }
    return data;
  }

  MultipartFile _multipartFile(PlatformFile file) {
    final path = file.path;
    if (path != null && path.isNotEmpty) {
      return MultipartFile.fromFileSync(path, filename: file.name);
    }
    final bytes = file.bytes;
    if (bytes != null) {
      return MultipartFile.fromBytes(bytes, filename: file.name);
    }
    throw const ServerException('Unable to read selected file');
  }
}
