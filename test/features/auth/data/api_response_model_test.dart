import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/core/error/exceptions.dart';
import 'package:sparko/features/auth/data/models/api_response_model.dart';

void main() {
  group('ApiResponseModel', () {
    test('fromJsonBool parses wrapper and ensureSuccess passes when isSuccess is true',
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
    });

    test('ensureSuccess throws ServerException when isSuccess is false', () {
      final raw = <String, dynamic>{
        'isSuccess': false,
        'message': 'failed',
        'data': null,
        'errors': <String>['e1'],
        'statusCode': 400,
      };
      final parsed = ApiResponseModel.fromJsonBool(raw, httpStatus: 400);
      expect(
        () => parsed.ensureSuccess(),
        throwsA(isA<ServerException>()),
      );
    });
  });
}
