import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/features/select_training_flow/data/datasource/training_applications_api_service.dart';
import 'package:sparko/features/select_training_flow/data/datasource/training_applications_remote_data_source.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';

void main() {
  group('TrainingApplicationsRemoteDataSource', () {
    test('maps available programs response', () async {
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(
        _TrainingApplicationsApiServiceFake(),
      );

      final page = await dataSource.getAvailablePrograms(
        programType: TrainingProgramType.cooperative,
        specialization: 'CS',
        duration: ProgramDuration.oneMonth,
      );

      expect(page.items.single.id, 'program-1');
      expect(page.items.single.duration, ProgramDuration.oneMonth);
      expect(page.totalCount, 1);
    });

    test('maps dashboard response', () async {
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(
        _TrainingApplicationsApiServiceFake(),
      );

      final dashboard = await dataSource.getDashboard();

      expect(dashboard.applicationId, 'application-1');
      expect(dashboard.preferences.single.status, PreferenceStatus.pending);
    });

    test('maps upload document string response to storage url', () async {
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(
        _TrainingApplicationsApiServiceFake(),
      );

      final document = await dataSource.uploadDocument(
        documentType: TrainingDocumentType.recommendationLetter,
        file: PlatformFile(
          name: 'letter.pdf',
          size: 128,
          bytes: Uint8List.fromList(<int>[1, 2, 3]),
        ),
      );

      expect(document.storageUrl, '/recommendationletters/file.pdf');
      expect(document.fileName, 'letter.pdf');
      expect(document.documentType, TrainingDocumentType.recommendationLetter);
    });

    test('maps acceptance details response', () async {
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(
        _TrainingApplicationsApiServiceFake(),
      );

      final details = await dataSource.getAcceptanceDetails('application-1');

      expect(details.applicationId, 'application-1');
      expect(details.programName, 'Software Engineering');
      expect(details.organizationName, 'STC');
      expect(details.startDate, DateTime(2026, 6, 21));
      expect(details.countryCity, 'Saudi Arabia، Riyadh');
    });

    test('cancel acceptance parses string success response', () async {
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(
        _TrainingApplicationsApiServiceFake(),
      );

      await expectLater(
        dataSource.cancelAcceptance('application-1'),
        completes,
      );
    });

    test('calculates payment price with request body', () async {
      final apiService = _TrainingApplicationsApiServiceFake();
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(apiService);

      final price = await dataSource.calculatePrice(
        programType: 'Cooperative',
        duration: 'OneMonth',
        couponCode: 'SPARKO15',
      );

      expect(price.finalPrice, 1020);
      expect(apiService.lastPriceRequest?.toJson(), <String, dynamic>{
        'programType': 'Cooperative',
        'duration': 'OneMonth',
        'couponCode': 'SPARKO15',
      });
    });

    test('initializes payment with request body', () async {
      final apiService = _TrainingApplicationsApiServiceFake();
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(apiService);

      final result = await dataSource.initializePayment(
        applicationId: 'application-1',
        couponCode: 'SPARKO15',
      );

      expect(result.invoiceNumber, 'INV-12345');
      expect(result.checkoutUrl, 'https://checkout.tap.company');
      expect(apiService.lastInitializeRequest?.toJson(), <String, dynamic>{
        'applicationId': 'application-1',
        'couponCode': 'SPARKO15',
      });
    });

    test('verifies payment with charge path parameter', () async {
      final apiService = _TrainingApplicationsApiServiceFake();
      final dataSource = TrainingApplicationsRemoteDataSourceImpl(apiService);

      final result = await dataSource.verifyPayment('chg_TS07A542023');

      expect(result.isCaptured, isTrue);
      expect(apiService.lastVerifiedChargeId, 'chg_TS07A542023');
    });
  });
}

class _TrainingApplicationsApiServiceFake
    implements TrainingApplicationsApiService {
  PaymentPriceRequest? lastPriceRequest;
  InitializePaymentRequest? lastInitializeRequest;
  String? lastVerifiedChargeId;

  @override
  Future<HttpResponse<dynamic>> getAvailablePrograms({
    required String programType,
    required String specialization,
    required String duration,
    String? search,
    int? page,
    int? pageSize,
  }) async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'items': <Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'program-1',
            'name': 'Software Engineering',
            'description': 'desc',
            'accessType': 'Public',
            'targetAudience': 'All',
            'durationText': 'OneMonth',
            'seatsCount': 5,
            'enrolledCount': 1,
            'branchName': 'Sparko',
            'status': 'Active',
          },
        ],
        'totalCount': 1,
        'page': 1,
        'pageSize': 20,
        'totalPages': 1,
      },
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> getDashboard() async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'applicationId': 'application-1',
        'preferences': <Map<String, dynamic>>[
          <String, dynamic>{
            'programId': 'program-1',
            'programName': 'Software Engineering',
            'organizationName': 'Sparko',
            'status': 'Pending',
            'recommendationNotes': '',
            'rejectionReason': '',
          },
        ],
      },
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> getAcceptanceDetails(
    String applicationId,
  ) async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'applicationId': applicationId,
        'programId': 'program-1',
        'programName': 'Software Engineering',
        'programType': 'Cooperative',
        'organizationName': 'STC',
        'universityName': 'King Saud University',
        'startDate': '2026-06-21',
        'endDate': '2026-07-21',
        'duration': 'OneMonth',
        'city': 'Riyadh',
        'country': 'Saudi Arabia',
        'trainingLocationLink': 'https://maps.example.com',
        'supervisorName': 'Supervisor',
        'evaluatorName': 'Evaluator',
      },
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> cancelAcceptance(String applicationId) async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': 'Cancelled',
      'errors': null,
      'statusCode': 200,
      'errorCode': null,
    });
  }

  @override
  Future<HttpResponse<dynamic>> calculatePrice(PaymentPriceRequest body) async {
    lastPriceRequest = body;
    return _response(<String, dynamic>{
      'programType': body.programType,
      'duration': body.duration,
      'currency': 'SAR',
      'originalPrice': 1200,
      'discount': 180,
      'finalPrice': 1020,
    });
  }

  @override
  Future<HttpResponse<dynamic>> initializePayment(
    InitializePaymentRequest body,
  ) async {
    lastInitializeRequest = body;
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'invoiceNumber': 'INV-12345',
        'checkoutUrl': 'https://checkout.tap.company',
      },
      'errors': null,
      'statusCode': 200,
      'errorCode': null,
    });
  }

  @override
  Future<HttpResponse<dynamic>> verifyPayment(String chargeId) async {
    lastVerifiedChargeId = chargeId;
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'tapChargeId': chargeId,
        'status': 'CAPTURED',
        'amount': 1200,
        'currency': 'SAR',
        'invoiceNumber': 'INV-12345',
        'isCaptured': true,
      },
      'errors': null,
      'statusCode': 200,
      'errorCode': null,
    });
  }

  @override
  Future<HttpResponse<dynamic>> submit(SubmitTrainingApplicationRequest body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> uploadDocument({
    required MultipartFile file,
    required String documentType,
  }) async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'تم رفع المستند بنجاح.',
      'data': '/recommendationletters/file.pdf',
      'errors': null,
      'statusCode': 200,
      'errorCode': null,
    });
  }

  @override
  Future<HttpResponse<dynamic>> validateDuration(Map<String, dynamic> body) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> getDigitalCard() {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> uploadDigitalCardPhoto({
    required MultipartFile photo,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<HttpResponse<dynamic>> verifyDigitalCard(String spkId) {
    throw UnimplementedError();
  }

  HttpResponse<dynamic> _response(Map<String, dynamic> body) {
    final response = Response<dynamic>(
      data: body,
      requestOptions: RequestOptions(path: '/api/training-applications'),
      statusCode: 200,
    );
    return HttpResponse<dynamic>(body, response);
  }
}
