import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:headphones_detection/headphones_detection.dart';

/// Service for detecting headphone connection state.
/// Binaural beats require stereo headphones to work properly.
class HeadphoneService {
  StreamSubscription<bool>? _subscription;
  final _stateController = StreamController<bool>.broadcast();

  /// Stream of headphone connection state (true = connected)
  Stream<bool> get isConnectedStream => _stateController.stream;

  /// Start listening for headphone state changes
  void startListening() {
    _subscription = HeadphonesDetection.headphonesStream.listen(
      (isConnected) {
        _stateController.add(isConnected);
        if (kDebugMode) {
          print('Headphones ${isConnected ? "connected" : "disconnected"}');
        }
      },
      onError: (error) {
        if (kDebugMode) {
          print('Headphone detection error: $error');
        }
        // Assume not connected on error
        _stateController.add(false);
      },
    );
  }

  /// Check current headphone state (one-time check)
  Future<bool> checkHeadphones() async {
    try {
      return await HeadphonesDetection.isHeadphonesConnected();
    } catch (e) {
      if (kDebugMode) {
        print('Headphone check error: $e');
      }
      return false;
    }
  }

  /// Stop listening and clean up
  void dispose() {
    _subscription?.cancel();
    _stateController.close();
  }
}
