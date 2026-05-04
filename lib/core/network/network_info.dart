/// Network contract to check connectivity state before remote calls.
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  const NetworkInfoImpl();

  @override
  Future<bool> get isConnected async {
    throw UnimplementedError('Implement connectivity check.');
  }
}
