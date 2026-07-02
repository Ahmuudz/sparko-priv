/// Core exception definitions used by data sources and API clients.
class AppException implements Exception {
  const AppException(this.message);

  final String message;

  @override
  String toString() => 'AppException(message: $message)';
}

class ServerException extends AppException {
  const ServerException([super.message = 'خطأ في الخادم']);
}

class CacheException extends AppException {
  const CacheException([super.message = 'خطأ في التخزين المحلي']);
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'خطأ في الشبكة']);
}
