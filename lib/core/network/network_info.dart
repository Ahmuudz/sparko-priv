/// Network contract to check connectivity state before remote calls.
abstract class NetworkInfo {
  Future<bool> get isConnected;
}

class NetworkInfoImpl implements NetworkInfo {
  const NetworkInfoImpl();

  @override
  Future<bool> get isConnected async {
    await Future<void>.delayed(const Duration(milliseconds: 120));
    return true;
  }
}
