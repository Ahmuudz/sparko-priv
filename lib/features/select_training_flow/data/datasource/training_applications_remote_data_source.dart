import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';
import 'package:sparko/features/select_training_flow/data/datasource/training_applications_api_service.dart';
import 'package:sparko/features/select_training_flow/data/models/digital_card_models.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:http_parser/http_parser.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

abstract class TrainingApplicationsRemoteDataSource {
  Future<UploadedTrainingDocument> uploadDocument({
    required TrainingDocumentType documentType,
    required PlatformFile file,
  });

  Future<DurationValidationResult> validateDuration({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration requestedDuration,
  });

  Future<PaymentPriceBreakdown> calculatePrice({
    required String programType,
    required String duration,
    String? couponCode,
  });

  Future<AvailableProgramsPage> getAvailablePrograms({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration duration,
    String? search,
    int page = 1,
    int pageSize = 20,
  });

  Future<void> submit(SubmitTrainingApplicationRequest request);

  Future<PaymentInitializationResult> initializePayment({
    required String applicationId,
    required String couponCode,
  });

  Future<PaymentVerificationResult> verifyPayment(String chargeId);

  Future<TrainingDashboard> getDashboard();

  Future<TrainingAcceptanceDetails> getAcceptanceDetails(String applicationId);

  Future<void> cancelAcceptance(String applicationId);

  Future<DigitalCard> getDigitalCard();

  Future<String> uploadDigitalCardPhoto(PlatformFile photo);

  Future<DigitalCardVerification> verifyDigitalCard(String spkId);
}

class TrainingApplicationsRemoteDataSourceImpl
    implements TrainingApplicationsRemoteDataSource {
  const TrainingApplicationsRemoteDataSourceImpl(this._apiService);

  final TrainingApplicationsApiService _apiService;

  @override
  Future<UploadedTrainingDocument> uploadDocument({
    required TrainingDocumentType documentType,
    required PlatformFile file,
  }) async {
    final multipartFile = await _multipartFile(file);
    final response = await _requestString(
      () => _apiService.uploadDocument(
        file: multipartFile,
        documentType: documentType.value,
      ),
    );
    final storageUrl = response.data;
    if (storageUrl == null || storageUrl.isEmpty) {
      throw const ServerException('Missing uploaded document url');
    }
    return UploadedTrainingDocument.fromFile(
      documentType: documentType,
      file: file,
      storageUrl: storageUrl,
    );
  }

  @override
  Future<DurationValidationResult> validateDuration({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration requestedDuration,
  }) async {
    final response = await _request(
      () => _apiService.validateDuration(<String, dynamic>{
        'programType': programType.value,
        'specialization': specialization,
        'requestedDuration': requestedDuration.value,
      }),
    );
    return DurationValidationResult.fromJson(
      _requireData(response, 'Empty duration validation payload'),
    );
  }

  @override
  Future<AvailableProgramsPage> getAvailablePrograms({
    required TrainingProgramType programType,
    required String specialization,
    required ProgramDuration duration,
    String? search,
    int page = 1,
    int pageSize = 20,
  }) async {
    final response = await _request(
      () => _apiService.getAvailablePrograms(
        programType: programType.value,
        specialization: specialization,
        duration: duration.value,
        search: search?.trim().isEmpty == true ? null : search,
        page: page,
        pageSize: pageSize,
      ),
    );
    return AvailableProgramsPage.fromJson(
      _requireData(response, 'Empty available programs payload'),
    );
  }

  @override
  Future<PaymentPriceBreakdown> calculatePrice({
    required String programType,
    required String duration,
    String? couponCode,
  }) async {
    final data = await _requestDirectMap(
      () => _apiService.calculatePrice(
        PaymentPriceRequest(
          programType: programType,
          duration: duration,
          couponCode: couponCode,
        ),
      ),
    );
    return PaymentPriceBreakdown.fromJson(data);
  }

  @override
  Future<void> submit(SubmitTrainingApplicationRequest request) async {
    await _request(() => _apiService.submit(request));
  }

  @override
  Future<PaymentInitializationResult> initializePayment({
    required String applicationId,
    required String couponCode,
  }) async {
    final response = await _request(
      () => _apiService.initializePayment(
        InitializePaymentRequest(
          applicationId: applicationId,
          couponCode: couponCode,
        ),
      ),
    );
    return PaymentInitializationResult.fromJson(
      _requireData(response, 'Empty payment initialization payload'),
    );
  }

  @override
  Future<PaymentVerificationResult> verifyPayment(String chargeId) async {
    final response = await _request(() => _apiService.verifyPayment(chargeId));
    return PaymentVerificationResult.fromJson(
      _requireData(response, 'Empty payment verification payload'),
    );
  }

  @override
  Future<TrainingDashboard> getDashboard() async {
    final response = await _request(_apiService.getDashboard);
    return TrainingDashboard.fromJson(
      _requireData(response, 'Empty dashboard payload'),
    );
  }

  @override
  Future<TrainingAcceptanceDetails> getAcceptanceDetails(
    String applicationId,
  ) async {
    final response = await _request(
      () => _apiService.getAcceptanceDetails(applicationId),
    );
    return TrainingAcceptanceDetails.fromJson(
      _requireData(response, 'Empty acceptance details payload'),
    );
  }

  @override
  Future<void> cancelAcceptance(String applicationId) async {
    await _requestString(() => _apiService.cancelAcceptance(applicationId));
  }

  @override
  Future<DigitalCard> getDigitalCard() async {
    final response = await _request(_apiService.getDigitalCard);
    return DigitalCard.fromJson(
      _requireData(response, 'Empty digital card payload'),
    );
  }

  @override
  Future<String> uploadDigitalCardPhoto(PlatformFile photo) async {
    final multipartFile = await _multipartFile(photo);
    final response = await _requestString(
      () => _apiService.uploadDigitalCardPhoto(photo: multipartFile),
    );
    final url = response.data;
    if (url == null || url.isEmpty) {
      throw const ServerException('Missing uploaded photo url');
    }
    return url;
  }

  @override
  Future<DigitalCardVerification> verifyDigitalCard(String spkId) async {
    final response = await _request(
      () => _apiService.verifyDigitalCard(spkId),
    );
    return DigitalCardVerification.fromJson(
      _requireData(response, 'Empty digital card verification payload'),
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

  Future<Map<String, dynamic>> _requestDirectMap(
    Future<HttpResponse<dynamic>> Function() call,
  ) async {
    try {
      final response = await call();
      final body = response.data;
      if (body is! Map<String, dynamic>) {
        throw const ServerException('Unexpected response format');
      }
      if (body.containsKey('isSuccess')) {
        final envelope = ApiResponseModel.fromJsonMap(
          body,
          httpStatus: response.response.statusCode ?? 0,
        );
        envelope.ensureSuccess();
        return _requireData(envelope, 'Empty response payload');
      }
      return body;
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
    if (name.endsWith('.jpg') || name.endsWith('.jpeg') || name.endsWith('.heic')) {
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
      return MediaType('application', 'vnd.openxmlformats-officedocument.wordprocessingml.document');
    }
    return null;
  }

  Future<MultipartFile> _multipartFile(PlatformFile file) {
    final path = file.path;
    final filename = _safeFilename(file.name);
    final mediaType = _getMediaType(filename);
    if (path != null && path.isNotEmpty) {
      return MultipartFile.fromFile(
        path,
        filename: filename,
        contentType: mediaType,
      );
    }
    final bytes = file.bytes;
    if (bytes != null) {
      return Future<MultipartFile>.value(
        MultipartFile.fromBytes(
          bytes,
          filename: filename,
          contentType: mediaType,
        ),
      );
    }
    throw const ServerException('Unable to read selected file');
  }
}
