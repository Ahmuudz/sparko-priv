import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:retrofit/dio.dart';
import 'package:sparko/features/profile/data/datasource/profile_api_service.dart';
import 'package:sparko/features/profile/data/datasource/profile_remote_data_source.dart';

void main() {
  group('ProfileRemoteDataSource', () {
    test('maps current profile response', () async {
      final dataSource = ProfileRemoteDataSourceImpl(_ProfileApiServiceFake());

      final profile = await dataSource.getCurrentProfile();

      expect(profile.fullName, 'Majed Baqshan');
      expect(profile.nationalId, '1234567890');
      expect(profile.phoneNumber, '+966500000000');
      expect(profile.email, 'majed@example.com');
      expect(profile.country, 'المملكة العربية السعودية');
      expect(profile.city, 'الرياض');
      expect(profile.classification, 'StudentUniversity');
      expect(profile.affiliationEntity, 'جامعة الملك سعود');
      expect(profile.studySpecialization, 'هندسة برمجيات');
      expect(profile.interestedMajor, 'الذكاء الاصطناعي');
      expect(profile.languageCode, 'ar');
      expect(profile.isNotificationEnabled, isTrue);
      expect(profile.isIdentityHidden, isFalse);
      expect(profile.allowPhotosInFinalReport, isTrue);
      expect(profile.avatarUrl, 'https://cdn.example.com/avatar.png');
      expect(profile.spkId, 'SPK-U-2026-01');
    });

    test('sends language request body', () async {
      final apiService = _ProfileApiServiceFake();
      final dataSource = ProfileRemoteDataSourceImpl(apiService);

      await dataSource.updateLanguage('ar');

      expect(apiService.lastLanguageBody, <String, dynamic>{
        'languageCode': 'ar',
      });
    });

    test('sends details request body', () async {
      final apiService = _ProfileApiServiceFake();
      final dataSource = ProfileRemoteDataSourceImpl(apiService);
      final body = <String, dynamic>{
        'fullName': 'Majed Baqshan',
        'nationalId': '1234567890',
        'phoneNumber': '+966500000000',
        'email': 'majed@example.com',
        'country': 'المملكة العربية السعودية',
        'city': 'الرياض',
        'classification': 'StudentUniversity',
        'affiliationEntity': 'جامعة الملك سعود',
        'studySpecialization': 'هندسة برمجيات',
        'interestedMajor': 'الذكاء الاصطناعي',
      };

      await dataSource.updateDetails(body);

      expect(apiService.lastDetailsBody, body);
    });

    test('sends notifications request body', () async {
      final apiService = _ProfileApiServiceFake();
      final dataSource = ProfileRemoteDataSourceImpl(apiService);

      await dataSource.updateNotifications(false);

      expect(apiService.lastNotificationsBody, <String, dynamic>{
        'isNotificationEnabled': false,
      });
    });

    test('sends privacy request body', () async {
      final apiService = _ProfileApiServiceFake();
      final dataSource = ProfileRemoteDataSourceImpl(apiService);

      await dataSource.updatePrivacy(
        isIdentityHidden: true,
        allowPhotosInFinalReport: false,
      );

      expect(apiService.lastPrivacyBody, <String, dynamic>{
        'isIdentityHidden': true,
        'allowPhotosInFinalReport': false,
      });
    });

    test('maps uploaded avatar url', () async {
      final dataSource = ProfileRemoteDataSourceImpl(_ProfileApiServiceFake());

      final avatarUrl = await dataSource.uploadAvatar(
        PlatformFile(
          name: 'avatar.png',
          size: 3,
          bytes: Uint8List.fromList(<int>[1, 2, 3]),
        ),
      );

      expect(avatarUrl, 'https://cdn.example.com/new-avatar.png');
    });

    test('maps support tickets response', () async {
      final dataSource = ProfileRemoteDataSourceImpl(_ProfileApiServiceFake());

      final tickets = await dataSource.getSupportTickets();

      expect(tickets, hasLength(1));
      expect(tickets.first.id, 'ticket-1');
      expect(tickets.first.type, '1');
      expect(tickets.first.description, 'Need support');
      expect(tickets.first.attachments.first.name, 'file.pdf');
    });

    test('sends create support ticket multipart fields', () async {
      final apiService = _ProfileApiServiceFake();
      final dataSource = ProfileRemoteDataSourceImpl(apiService);

      await dataSource.createSupportTicket(
        type: '2',
        description: 'Update my data',
      );

      expect(apiService.lastTicketType, '2');
      expect(apiService.lastTicketDescription, 'Update my data');
    });
  });
}

class _ProfileApiServiceFake implements ProfileApiService {
  Map<String, dynamic>? lastLanguageBody;
  Map<String, dynamic>? lastDetailsBody;
  Map<String, dynamic>? lastNotificationsBody;
  Map<String, dynamic>? lastPrivacyBody;
  String? lastTicketType;
  String? lastTicketDescription;

  @override
  Future<HttpResponse<dynamic>> getCurrentProfile() async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'fullName': 'Majed Baqshan',
        'nationalId': '1234567890',
        'phoneNumber': '+966500000000',
        'email': 'majed@example.com',
        'country': 'المملكة العربية السعودية',
        'city': 'الرياض',
        'classification': 'StudentUniversity',
        'affiliationEntity': 'جامعة الملك سعود',
        'studySpecialization': 'هندسة برمجيات',
        'interestedMajor': 'الذكاء الاصطناعي',
        'languageCode': 'ar',
        'isNotificationEnabled': true,
        'isIdentityHidden': false,
        'allowPhotosInFinalReport': true,
        'avatarUrl': 'https://cdn.example.com/avatar.png',
        'spkId': 'SPK-U-2026-01',
      },
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> updateLanguage(
    Map<String, dynamic> body,
  ) async {
    lastLanguageBody = body;
    return _boolResponse();
  }

  @override
  Future<HttpResponse<dynamic>> updateDetails(Map<String, dynamic> body) async {
    lastDetailsBody = body;
    return _boolResponse();
  }

  @override
  Future<HttpResponse<dynamic>> updateNotifications(
    Map<String, dynamic> body,
  ) async {
    lastNotificationsBody = body;
    return _boolResponse();
  }

  @override
  Future<HttpResponse<dynamic>> updatePrivacy(Map<String, dynamic> body) async {
    lastPrivacyBody = body;
    return _boolResponse();
  }

  @override
  Future<HttpResponse<dynamic>> uploadAvatar(MultipartFile file) async {
    expect(file.filename, 'avatar.png');
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': 'https://cdn.example.com/new-avatar.png',
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> getSupportTickets() async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'ticket-1',
          'type': '1',
          'description': 'Need support',
          'status': 'Active',
          'createdAt': '2026-06-24T12:00:00Z',
          'attachments': <Map<String, dynamic>>[
            <String, dynamic>{
              'fileName': 'file.pdf',
              'fileSizeMb': 2.4,
              'fileUrl': 'https://cdn.example.com/file.pdf',
            },
          ],
          'response': 'Done',
        },
      ],
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> getSupportTicketDetails(
    String id,
    String ticketId,
  ) async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': <String, dynamic>{
        'id': id,
        'type': '1',
        'description': 'Need support',
        'status': 'Active',
        'createdAt': '2026-06-24T12:00:00Z',
        'attachments': const <Map<String, dynamic>>[],
        'response': 'Done',
      },
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> createSupportTicket({
    required String type,
    required String description,
    MultipartFile? attachment,
  }) async {
    lastTicketType = type;
    lastTicketDescription = description;
    return _boolResponse();
  }

  HttpResponse<dynamic> _boolResponse() {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': true,
      'errors': null,
      'statusCode': 200,
    });
  }

  HttpResponse<dynamic> _response(Map<String, dynamic> body) {
    final response = Response<dynamic>(
      data: body,
      requestOptions: RequestOptions(path: '/api/Profile/user/me'),
      statusCode: 200,
    );
    return HttpResponse<dynamic>(body, response);
  }

  @override
  Future<HttpResponse<dynamic>> getChatHistory(String roomId) async {
    return _response(<String, dynamic>{
      'isSuccess': true,
      'message': 'Success',
      'data': const <Map<String, dynamic>>[],
      'errors': null,
      'statusCode': 200,
    });
  }

  @override
  Future<HttpResponse<dynamic>> sendChatMessage(
    String roomId,
    Map<String, dynamic> body,
  ) async {
    return _boolResponse();
  }
}
