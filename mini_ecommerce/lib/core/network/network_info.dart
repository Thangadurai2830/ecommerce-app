/// Abstraction for checking internet connectivity.
abstract class NetworkInfo {
  Future<bool> get isConnected;
}
