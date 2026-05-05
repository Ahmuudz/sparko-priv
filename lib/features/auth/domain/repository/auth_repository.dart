import '../entities/user.dart';

/// Domain contract for authentication operations.
abstract class AuthRepository {
  Future<User> login({required String identifier, required String password});

  Future<User> register({
    required String email,
    required String phone,
    required String password,
    required String nationalId, 
    
  });

  Future<void> verifyOtp({required String code});

  Future<void> logout();
}
