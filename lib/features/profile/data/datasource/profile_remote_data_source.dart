import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';
import 'package:sparko/features/profile/data/datasource/profile_api_service.dart';
import 'package:http_parser/http_parser.dart';
import 'package:sparko/features/profile/data/models/chat_message_model.dart';
import 'package:sparko/features/profile/data/models/support_ticket_models.dart';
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

  Future<List<SupportTicketModel>> getSupportTickets();

  Future<SupportTicketModel> getSupportTicketDetails(String id);

  Future<void> createSupportTicket({
    required String type,
    required String description,
    PlatformFile? attachment,
  });

  Future<List<ChatMessageModel>> getChatHistory(String roomId);

  Future<void> sendChatMessage(String roomId, String messageText);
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

  @override
  Future<List<SupportTicketModel>> getSupportTickets() async {
    final response = await _requestList(_apiService.getSupportTickets);
    return response
        .whereType<Map<String, dynamic>>()
        .map(SupportTicketModel.fromJson)
        .toList(growable: false);
  }

  @override
  Future<SupportTicketModel> getSupportTicketDetails(String id) async {
    final response = await _request(
      () => _apiService.getSupportTicketDetails(id, id),
    );
    final data = _requireData(response, 'Empty ticket details payload');
    return SupportTicketModel.fromJson(data);
  }

  @override
  Future<void> createSupportTicket({
    required String type,
    required String description,
    PlatformFile? attachment,
  }) async {
    await _requestBool(
      () => _apiService.createSupportTicket(
        type: type,
        description: description,
        attachment: attachment == null ? null : _multipartFile(attachment),
      ),
    );
  }

  @override
  Future<List<ChatMessageModel>> getChatHistory(String roomId) async {
    final response = await _requestList(
      () => _apiService.getChatHistory(roomId),
    );
    return response
        .whereType<Map<String, dynamic>>()
        .map(ChatMessageModel.fromJson)
        .toList(growable: false);
  }

  @override
  Future<void> sendChatMessage(String roomId, String messageText) async {
    await _request(
      () => _apiService.sendChatMessage(roomId, <String, dynamic>{
        'messageText': messageText,
      }),
    );
  }

  Future<ApiResponseModel<Map<String, dynamic>>> _request(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final envelope = ApiResponseModel.fromJsonMap(
        _normalizeResponseData(response.data),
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
        _normalizeResponseData(response.data),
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
        _normalizeResponseData(response.data),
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

  Future<List<dynamic>> _requestList(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final body = _normalizeResponseData(response.data);
      if (body is! Map<String, dynamic>) {
        throw const ServerException('Unexpected response format');
      }
      final envelope = ApiResponseModel<List<dynamic>>(
        isSuccess: body['isSuccess'] as bool? ?? false,
        message: body['message'] as String? ?? '',
        data: body['data'] is List ? body['data'] as List<dynamic> : null,
        errors: const <String>[],
        statusCode:
            body['statusCode'] as int? ?? response.response.statusCode ?? 0,
      );
      envelope.ensureSuccess();
      return envelope.data ?? const <dynamic>[];
    } on DioException catch (error) {
      final mappedError = error.error;
      if (mappedError is AppException) {
        throw mappedError;
      }
      rethrow;
    }
  }

  dynamic _normalizeResponseData(dynamic data) {
    if (data is String) {
      return jsonDecode(data);
    }
    return data;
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

  String _safeFilename(String filename) {
    final dotIndex = filename.lastIndexOf('.');
    if (dotIndex != -1) {
      final ext = filename.substring(dotIndex).toLowerCase();
      if (ext == '.jpeg' || ext == '.heic') {
        return '${filename.substring(0, dotIndex)}.jpg';
      }
      return '${filename.substring(0, dotIndex)}$ext';
    }
    return filename;
  }

  MediaType? _getMediaType(String filename) {
    final name = filename.toLowerCase();
    if (name.endsWith('.png')) {
      return MediaType('image', 'png');
    }
    if (name.endsWith('.jpg') ||
        name.endsWith('.jpeg') ||
        name.endsWith('.heic')) {
      return MediaType('image', 'jpeg');
    }
    if (name.endsWith('.gif')) {
      return MediaType('image', 'gif');
    }
    if (name.endsWith('.pdf')) {
      return MediaType('application', 'pdf');
    }
    if (name.endsWith('.doc')) {
      return MediaType('application', 'msword');
    }
    if (name.endsWith('.docx')) {
      return MediaType(
        'application',
        'vnd.openxmlformats-officedocument.wordprocessingml.document',
      );
    }
    return null;
  }

  MultipartFile _multipartFile(PlatformFile file) {
    final path = file.path;
    final filename = _safeFilename(file.name);
    final mediaType = _getMediaType(filename);
    if (path != null && path.isNotEmpty) {
      return MultipartFile.fromFileSync(
        path,
        filename: filename,
        contentType: mediaType,
      );
    }
    final bytes = file.bytes;
    if (bytes != null) {
      return MultipartFile.fromBytes(
        bytes,
        filename: filename,
        contentType: mediaType,
      );
    }
    throw const ServerException('Unable to read selected file');
  }
}
