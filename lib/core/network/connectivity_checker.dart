import 'package:connectivity_plus/connectivity_plus.dart';

/// Abstracts device network availability so data sources stay testable and
/// offline simulation works seamlessly on real devices and simulators.
abstract interface class ConnectivityChecker {
  Future<bool> hasConnection();
}

/// Uses [Connectivity] to determine whether the device currently has an active
/// network interface.
class ConnectivityPlusChecker implements ConnectivityChecker {
  ConnectivityPlusChecker({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Future<bool> hasConnection() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.any((result) => result != ConnectivityResult.none);
    } catch (_) {
      // Fallback safely on platforms/environments where plugin channels are
      // unavailable (e.g., headless tests).
      return true;
    }
  }
}
