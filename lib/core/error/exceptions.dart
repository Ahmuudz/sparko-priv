/// Core exception definitions used by data sources and API clients.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => 'AppException(message: $message)';
}

class ServerException extends AppException {
  const ServerException([super.message = 'Server exception']);
}

class CacheException extends AppException {
  const CacheException([super.message = 'Cache exception']);
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'Network exception']);
}
