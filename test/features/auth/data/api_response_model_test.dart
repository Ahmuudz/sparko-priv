import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';

void main() {
  group('ApiResponseModel', () {
    test(
      'fromJsonBool parses wrapper and ensureSuccess passes when isSuccess is true',
      () {
        final raw = <String, dynamic>{
          'isSuccess': true,
          'message': 'ok',
          'data': true,
          'errors': <dynamic>[],
          'statusCode': 200,
        };
        final parsed = ApiResponseModel.fromJsonBool(raw, httpStatus: 200);
        expect(parsed.isSuccess, isTrue);
        expect(parsed.data, isTrue);
        expect(() => parsed.ensureSuccess(), returnsNormally);
      },
    );

    test('ensureSuccess throws ServerException when isSuccess is false', () {
      final raw = <String, dynamic>{
        'isSuccess': false,
        'message': 'failed',
        'data': null,
        'errors': <String>['e1'],
        'statusCode': 400,
      };
      final parsed = ApiResponseModel.fromJsonBool(raw, httpStatus: 400);
      expect(() => parsed.ensureSuccess(), throwsA(isA<ServerException>()));
    });

    test('fromJsonMap parses profile isFirstTimeLogin true', () {
      final raw = <String, dynamic>{
        'isSuccess': true,
        'message': 'Success',
        'data': <String, dynamic>{'isFirstTimeLogin': true},
        'errors': null,
        'statusCode': 200,
      };

      final parsed = ApiResponseModel.fromJsonMap(raw, httpStatus: 200);

      expect(parsed.data?['isFirstTimeLogin'], isTrue);
      expect(() => parsed.ensureSuccess(), returnsNormally);
    });

    test('fromJsonMap parses profile isFirstTimeLogin false', () {
      final raw = <String, dynamic>{
        'isSuccess': true,
        'message': 'Success',
        'data': <String, dynamic>{'isFirstTimeLogin': false},
        'errors': null,
        'statusCode': 200,
      };

      final parsed = ApiResponseModel.fromJsonMap(raw, httpStatus: 200);

      expect(parsed.data?['isFirstTimeLogin'], isFalse);
      expect(() => parsed.ensureSuccess(), returnsNormally);
    });

    test('fromJsonString parses upload document storage path', () {
      final raw = <String, dynamic>{
        'isSuccess': true,
        'message': 'تم رفع المستند بنجاح.',
        'data': '/recommendationletters/file.pdf',
        'errors': null,
        'statusCode': 200,
        'errorCode': null,
      };

      final parsed = ApiResponseModel.fromJsonString(raw, httpStatus: 200);

      expect(parsed.data, '/recommendationletters/file.pdf');
      expect(() => parsed.ensureSuccess(), returnsNormally);
    });

    test('fromJsonString parses map imageUrl payload', () {
      final raw = <String, dynamic>{
        'isSuccess': true,
        'message': 'Success',
        'data': <String, dynamic>{'imageUrl': '/avatars/file.jpg'},
        'errors': null,
        'statusCode': 200,
      };

      final parsed = ApiResponseModel.fromJsonString(raw, httpStatus: 200);

      expect(parsed.data, '/avatars/file.jpg');
      expect(() => parsed.ensureSuccess(), returnsNormally);
    });
  });
}
