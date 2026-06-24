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
  });
}

class _ProfileApiServiceFake implements ProfileApiService {
  Map<String, dynamic>? lastLanguageBody;
  Map<String, dynamic>? lastDetailsBody;
  Map<String, dynamic>? lastNotificationsBody;
  Map<String, dynamic>? lastPrivacyBody;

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
}
