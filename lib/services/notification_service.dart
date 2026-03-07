// Flutter equivalent of NotificationService.tsx + /api/notifications/route.ts
// Uses: flutter_local_notifications for in-app banners
// Uses: firebase_messaging for push notifications (FCM replaces Capacitor PushNotifications)
// Falls back to polling every 30s (same as web version)

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'api_client.dart';

class OyaNotification {
  final int id;
  final int userId;
  final String title;
  final String body;
  final String type; // 'ride' | 'delivery' | 'food' | 'wallet' | 'promo'
  final bool read;
  final Map<String, dynamic> data;
  final DateTime createdAt;

  const OyaNotification({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.type,
    required this.read,
    required this.data,
    required this.createdAt,
  });

  factory OyaNotification.fromJson(Map<String, dynamic> json) => OyaNotification(
        id: json['id'] as int,
        userId: json['user_id'] as int,
        title: json['title'] as String,
        body: json['body'] as String,
        type: json['type'] as String,
        read: json['read'] ?? false,
        data: (json['data'] as Map<String, dynamic>?) ?? {},
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

/// Flutter equivalent of NotificationService.tsx
/// Manages in-app notification banners + polling from API
class NotificationService extends ChangeNotifier {
  final _api = ApiClient();

  List<OyaNotification> _notifications = [];
  OyaNotification? _currentBanner; // shown as in-app banner
  bool _showBanner = false;
  Timer? _pollTimer;

  List<OyaNotification> get notifications => _notifications;
  OyaNotification? get currentBanner => _currentBanner;
  bool get showBanner => _showBanner;
  int get unreadCount => _notifications.where((n) => !n.read).length;

  /// Call from main.dart after user logs in
  Future<void> init(int userId) async {
    await fetchNotifications(userId);
    // Poll every 30 seconds (same interval as web version)
    _pollTimer = Timer.periodic(
      const Duration(seconds: 30),
      (_) => fetchNotifications(userId),
    );
  }

  Future<void> fetchNotifications(int userId) async {
    try {
      final data = await _api.get('/api/notifications', params: {'userId': userId.toString()});
      final list = (data as List<dynamic>)
          .map((e) => OyaNotification.fromJson(e as Map<String, dynamic>))
          .toList();

      // Check for new notifications to show as banner
      if (_notifications.isNotEmpty && list.isNotEmpty) {
        final newest = list.first;
        if (!_notifications.any((n) => n.id == newest.id) && !newest.read) {
          _showAsBanner(newest);
        }
      }

      _notifications = list;
      notifyListeners();
    } catch (e) {
      debugPrint('NotificationService: fetch failed — $e');
    }
  }

  Future<void> markAsRead(int notificationId) async {
    try {
      await _api.patch('/api/notifications', {'notificationId': notificationId});
      _notifications = _notifications.map((n) {
        return n.id == notificationId
            ? OyaNotification(
                id: n.id, userId: n.userId, title: n.title, body: n.body,
                type: n.type, read: true, data: n.data, createdAt: n.createdAt)
            : n;
      }).toList();
      notifyListeners();
    } catch (e) {
      debugPrint('NotificationService: markAsRead failed — $e');
    }
  }

  Future<void> markAllRead() async {
    for (final n in _notifications.where((n) => !n.read)) {
      await markAsRead(n.id);
    }
  }

  /// Register FCM token with backend
  Future<void> registerToken(int userId, String token, String platform) async {
    try {
      await _api.post('/api/notifications/register', {
        'userId': userId,
        'token': token,
        'platform': platform,
      });
    } catch (e) {
      debugPrint('NotificationService: token registration failed — $e');
    }
  }

  void _showAsBanner(OyaNotification notification) {
    _currentBanner = notification;
    _showBanner = true;
    notifyListeners();

    // Auto-dismiss after 4 seconds
    Future.delayed(const Duration(seconds: 4), dismissBanner);
  }

  void dismissBanner() {
    _showBanner = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }
}

/// In-app notification banner widget
/// Equivalent to the animated banner in NotificationService.tsx
class OyaNotificationBanner extends StatelessWidget {
  final OyaNotification notification;
  final VoidCallback onDismiss;

  const OyaNotificationBanner({
    super.key,
    required this.notification,
    required this.onDismiss,
  });

  Color get _typeColor {
    switch (notification.type) {
      case 'ride': return const Color(0xFF2563EB);
      case 'food': return const Color(0xFFF97316);
      case 'delivery': return const Color(0xFF7C3AED);
      case 'wallet': return const Color(0xFF10B981);
      default: return const Color(0xFF10B981);
    }
  }

  IconData get _typeIcon {
    switch (notification.type) {
      case 'ride': return Icons.directions_car_rounded;
      case 'food': return Icons.restaurant_rounded;
      case 'delivery': return Icons.local_shipping_rounded;
      case 'wallet': return Icons.account_balance_wallet_rounded;
      default: return Icons.notifications_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: MediaQuery.of(context).padding.top + 8,
      left: 16,
      right: 16,
      child: Material(
        elevation: 12,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border(left: BorderSide(color: _typeColor, width: 4)),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: _typeColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(_typeIcon, color: _typeColor, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(notification.title,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                    const SizedBox(height: 2),
                    Text(notification.body,
                        style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                  ],
                ),
              ),
              GestureDetector(
                onTap: onDismiss,
                child: const Icon(Icons.close_rounded, color: Color(0xFF94A3B8), size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
