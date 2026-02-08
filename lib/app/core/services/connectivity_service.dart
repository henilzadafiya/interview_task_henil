import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get/get.dart';

class ConnectivityService extends GetxService {
  final _connectivity = Connectivity();
  final isConnected = true.obs;
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  Future<ConnectivityService> init() async {
    final results = await _connectivity.checkConnectivity();
    _updateConnectionStatus(results);
    _subscription = _connectivity.onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
    return this;
  }

  void _updateConnectionStatus(List<ConnectivityResult> results) {
    isConnected.value = results.any(
      (r) => r != ConnectivityResult.none,
    );
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }
}
