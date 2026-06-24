import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sparko/core/network/auth_token_storage.dart';

void main() {
  group('AuthTokenStorage', () {
    test('saves and clears auth tokens', () async {
      SharedPreferences.setMockInitialValues(<String, Object>{});
      final preferences = await SharedPreferences.getInstance();
      final storage = AuthTokenStorage(preferences);

      await storage.saveTokens(
        accessToken: 'access',
        refreshToken: 'refresh',
        refreshTokenExpiration: 'expires',
      );

      expect(storage.accessToken, 'access');
      expect(storage.refreshToken, 'refresh');
      expect(storage.refreshTokenExpiration, 'expires');
      expect(storage.isLoggedIn, isTrue);

      await storage.clear();

      expect(storage.accessToken, isNull);
      expect(storage.refreshToken, isNull);
      expect(storage.refreshTokenExpiration, isNull);
      expect(storage.isLoggedIn, isFalse);
    });
  });
}
