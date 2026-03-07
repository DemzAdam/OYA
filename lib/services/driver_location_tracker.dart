// Flutter equivalent of DriverLocationTracker.tsx
// Uses: geolocator package (replaces @capacitor/geolocation)
// Watches position and sends updates to /api/orders/tracking

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'order_service.dart';

enum TrackingStatus { idle, connecting, active, error }

/// Watches device GPS and streams location updates to the backend.
/// Drop into any screen that needs live driver tracking.
class DriverLocationTracker extends ChangeNotifier {
  final int orderId;

  TrackingStatus _status = TrackingStatus.idle;
  String? _errorMessage;
  StreamSubscription<Position>? _positionSub;

  TrackingStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isActive => _status == TrackingStatus.active;

  DriverLocationTracker({required this.orderId});

  Future<void> startTracking() async {
    _status = TrackingStatus.connecting;
    notifyListeners();

    try {
      // Request permission (replaces Capacitor.requestPermissions)
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        _status = TrackingStatus.error;
        _errorMessage = 'Location permission denied';
        notifyListeners();
        return;
      }

      // Watch position — mirrors Geolocation.watchPosition options
      const locationSettings = LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10, // update every 10 metres
      );

      _positionSub = Geolocator.getPositionStream(locationSettings: locationSettings)
          .listen(
        _onPosition,
        onError: (e) {
          _status = TrackingStatus.error;
          _errorMessage = e.toString();
          notifyListeners();
        },
      );
    } catch (e) {
      _status = TrackingStatus.error;
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  void stopTracking() {
    _positionSub?.cancel();
    _positionSub = null;
    _status = TrackingStatus.idle;
    notifyListeners();
  }

  Future<void> _onPosition(Position position) async {
    _status = TrackingStatus.active;
    _errorMessage = null;
    notifyListeners();

    try {
      await OrderService().updateLocation(
        orderId: orderId,
        latitude: position.latitude,
        longitude: position.longitude,
        status: 'in_transit',
        message: 'Driver location updated',
      );
    } catch (e) {
      debugPrint('DriverLocationTracker: failed to send location — $e');
    }
  }

  @override
  void dispose() {
    stopTracking();
    super.dispose();
  }
}

/// UI widget — shows tracking status bar at the bottom of the screen.
/// Equivalent to the JSX returned by DriverLocationTracker.tsx.
class DriverLocationTrackerBar extends StatelessWidget {
  final TrackingStatus status;
  final String? errorMessage;

  const DriverLocationTrackerBar({
    super.key,
    required this.status,
    this.errorMessage,
  });

  @override
  Widget build(BuildContext context) {
    if (status == TrackingStatus.idle) return const SizedBox.shrink();

    final (Color dotColor, bool pulse, String title, String subtitle) = switch (status) {
      TrackingStatus.active => (
          const Color(0xFF10B981),
          true,
          'Location Sharing Active',
          'Customer can see your location in real-time'
        ),
      TrackingStatus.error => (
          const Color(0xFFE05252),
          false,
          'Location Error',
          errorMessage ?? 'Unknown error'
        ),
      _ => (
          const Color(0xFFF59E0B),
          true,
          'Connecting...',
          'Starting location tracking'
        ),
    };

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          _StatusDot(color: dotColor, pulse: pulse),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: status == TrackingStatus.error
                          ? const Color(0xFFE05252)
                          : const Color(0xFF1E293B),
                    )),
                Text(subtitle,
                    style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusDot extends StatefulWidget {
  final Color color;
  final bool pulse;
  const _StatusDot({required this.color, required this.pulse});

  @override
  State<_StatusDot> createState() => _StatusDotState();
}

class _StatusDotState extends State<_StatusDot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    if (widget.pulse) _ctrl.repeat(reverse: true);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          color: widget.pulse
              ? widget.color.withOpacity(0.4 + 0.6 * _ctrl.value)
              : widget.color,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}
