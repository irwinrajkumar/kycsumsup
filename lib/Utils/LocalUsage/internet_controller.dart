// import 'dart:async';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/cupertino.dart';
//
// /// Enum representing the network status
// enum NetworkStatus { initial, connected, disconnected }
//
// class NetworkProvider extends ChangeNotifier {
//   NetworkStatus _networkStatus = NetworkStatus.initial;
//   final Connectivity _connectivity = Connectivity();
//   StreamSubscription<List<ConnectivityResult>>? _subscription; // ✅ Fixed type
//
//   /// Constructor: Checks initial network status and listens for network changes
//   NetworkProvider() {
//     _checkNetworkStatus(); // Ensure the app starts with the correct status
//     _subscription = _connectivity.onConnectivityChanged.listen((result) {
//       _updateNetworkStatus(result.isNotEmpty ? result.first : ConnectivityResult.none);
//     });
//   }
//
//   /// Getter for network status
//   NetworkStatus get networkStatus => _networkStatus;
//
//   /// Manually check and update network status
//   Future<void> _checkNetworkStatus() async {
//     final result = await _connectivity.checkConnectivity();
//     _updateNetworkStatus(result.isNotEmpty ? result.first : ConnectivityResult.none);
//   }
//
//   /// Update network status based on connectivity result
//   void _updateNetworkStatus(ConnectivityResult result) {
//     if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
//       _networkStatus = NetworkStatus.connected;
//     } else {
//       _networkStatus = NetworkStatus.disconnected;
//     }
//     notifyListeners();
//   }
//
//   /// Dispose to prevent memory leaks
//   @override
//   void dispose() {
//     _subscription?.cancel();
//     super.dispose();
//   }
// }

import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';

/// Enum representing the network status
enum NetworkStatus { initial, connected, disconnected }

class NetworkProvider extends ChangeNotifier {
  NetworkStatus _networkStatus = NetworkStatus.initial;
  bool _isLoading = false; // ✅ Added loading state
  final Connectivity _connectivity = Connectivity();
  StreamSubscription<List<ConnectivityResult>>? _subscription;

  /// Constructor: Checks initial network status and listens for network changes
  NetworkProvider() {
    _checkNetworkStatus();
    _subscription = _connectivity.onConnectivityChanged.listen((result) {
      _updateNetworkStatus(result.isNotEmpty ? result.first : ConnectivityResult.none);
    });
  }

  /// Getter for network status
  NetworkStatus get networkStatus => _networkStatus;

  /// Getter for loading state
  bool get isLoading => _isLoading;
  // bool isLoading = false;
  /// Manually check and update network status
  Future<void> _checkNetworkStatus() async {
    setLoader(true);
    // _isLoading = true; // ✅ Show loader
    notifyListeners();

    final result = await _connectivity.checkConnectivity();
    _updateNetworkStatus(result.isNotEmpty ? result.first : ConnectivityResult.none);

    // _isLoading = false; // ✅ Hide loader after checking
    setLoader(false);
    notifyListeners();
  }

  /// Update network status based on connectivity result
  void _updateNetworkStatus(ConnectivityResult result) {
    if (result == ConnectivityResult.mobile || result == ConnectivityResult.wifi) {
      _networkStatus = NetworkStatus.connected;
    } else {
      _networkStatus = NetworkStatus.disconnected;
    }
    notifyListeners();
  }

  /// Dispose to prevent memory leaks
  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
  void setLoader(bool val) {
    _isLoading = val;
    notifyListeners();
  }

}
