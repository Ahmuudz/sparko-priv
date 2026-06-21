import '../repository/auth_repository.dart';

/// Reads the current profile flag used to route users after login.
class GetIsFirstTimeLoginUseCase {
  const GetIsFirstTimeLoginUseCase(this._repository);

  final AuthRepository _repository;

  Future<bool> call({required String accessToken}) {
    return _repository.getIsFirstTimeLogin(accessToken: accessToken);
  }
}
