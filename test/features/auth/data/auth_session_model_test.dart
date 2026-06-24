import 'package:flutter_test/flutter_test.dart';
import 'package:sparko/features/auth/data/models/auth_session_model.dart';

void main() {
  test('AuthSessionModel reads accessToken fallback', () {
    final session = AuthSessionModel.fromJson(<String, dynamic>{
      'userName': 'user',
      'email': 'user@example.com',
      'roles': <String>['Trainee'],
      'isAuthenticated': true,
      'accessToken': 'access-token',
      'refreshToken': 'refresh-token',
    });

    expect(session.accessToken, 'access-token');
    expect(session.refreshToken, 'refresh-token');
  });
}
