import 'package:shared_preferences/shared_preferences.dart';

class AuthTokenStorage {
  const AuthTokenStorage(this._preferences);

  static const String _accessTokenKey = 'auth_access_token';
  static const String _refreshTokenKey = 'auth_refresh_token';
  static const String _refreshTokenExpirationKey =
      'auth_refresh_token_expiration';
  static const String _isLoggedInKey = 'auth_is_logged_in';

  final SharedPreferences _preferences;

  String? get accessToken => _preferences.getString(_accessTokenKey);

  String? get refreshToken => _preferences.getString(_refreshTokenKey);

  String? get refreshTokenExpiration {
    return _preferences.getString(_refreshTokenExpirationKey);
  }

  bool get isLoggedIn => _preferences.getBool(_isLoggedInKey) ?? false;

  Future<void> saveTokens({
    required String accessToken,
    String? refreshToken,
    String? refreshTokenExpiration,
  }) async {
    await _preferences.setString(_accessTokenKey, accessToken);
    await _setOrRemove(_refreshTokenKey, refreshToken);
    await _setOrRemove(_refreshTokenExpirationKey, refreshTokenExpiration);
    await _preferences.setBool(_isLoggedInKey, true);
  }

  Future<void> saveAccessToken(String accessToken) async {
    await _preferences.setString(_accessTokenKey, accessToken);
    await _preferences.setBool(_isLoggedInKey, true);
  }

  Future<void> clear() async {
    await _preferences.remove(_accessTokenKey);
    await _preferences.remove(_refreshTokenKey);
    await _preferences.remove(_refreshTokenExpirationKey);
    await _preferences.setBool(_isLoggedInKey, false);
  }

  Future<void> _setOrRemove(String key, String? value) {
    if (value == null || value.isEmpty) {
      return _preferences.remove(key);
    }
    return _preferences.setString(key, value);
  }
}
