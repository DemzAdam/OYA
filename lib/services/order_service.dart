// Flutter equivalent of /api/orders/route.ts
// Handles: GET (by id/user/status), POST (create), PATCH (update status)

import 'api_client.dart';

class OyaOrder {
  final int id;
  final int userId;
  final String orderType; // 'ride', 'food', 'package'
  final String status;
  final String? pickupAddress;
  final double? pickupLatitude;
  final double? pickupLongitude;
  final String? dropoffAddress;
  final double? dropoffLatitude;
  final double? dropoffLongitude;
  final String? vehicleType;
  final double? distanceKm;
  final double? baseFare;
  final double tipAmount;
  final double totalAmount;
  final String? paymentMethod;
  final String? notes;
  final String? driverName;
  final String? driverPhone;
  final String? driverVehicle;
  final DateTime? estimatedArrival;
  final DateTime createdAt;

  const OyaOrder({
    required this.id,
    required this.userId,
    required this.orderType,
    required this.status,
    this.pickupAddress,
    this.pickupLatitude,
    this.pickupLongitude,
    this.dropoffAddress,
    this.dropoffLatitude,
    this.dropoffLongitude,
    this.vehicleType,
    this.distanceKm,
    this.baseFare,
    this.tipAmount = 0,
    required this.totalAmount,
    this.paymentMethod,
    this.notes,
    this.driverName,
    this.driverPhone,
    this.driverVehicle,
    this.estimatedArrival,
    required this.createdAt,
  });

  factory OyaOrder.fromJson(Map<String, dynamic> json) => OyaOrder(
        id: json['id'] as int,
        userId: json['user_id'] as int,
        orderType: json['order_type'] as String,
        status: json['status'] as String,
        pickupAddress: json['pickup_address'] as String?,
        pickupLatitude: (json['pickup_latitude'] as num?)?.toDouble(),
        pickupLongitude: (json['pickup_longitude'] as num?)?.toDouble(),
        dropoffAddress: json['dropoff_address'] as String?,
        dropoffLatitude: (json['dropoff_latitude'] as num?)?.toDouble(),
        dropoffLongitude: (json['dropoff_longitude'] as num?)?.toDouble(),
        vehicleType: json['vehicle_type'] as String?,
        distanceKm: (json['distance_km'] as num?)?.toDouble(),
        baseFare: (json['base_fare'] as num?)?.toDouble(),
        tipAmount: (json['tip_amount'] ?? 0).toDouble(),
        totalAmount: (json['total_amount'] ?? 0).toDouble(),
        paymentMethod: json['payment_method'] as String?,
        notes: json['notes'] as String?,
        driverName: json['driver_name'] as String?,
        driverPhone: json['driver_phone'] as String?,
        driverVehicle: json['driver_vehicle'] as String?,
        estimatedArrival: json['estimated_arrival'] != null
            ? DateTime.tryParse(json['estimated_arrival'] as String)
            : null,
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class OrderTracking {
  final int id;
  final int orderId;
  final String status;
  final String message;
  final double? latitude;
  final double? longitude;
  final DateTime createdAt;

  const OrderTracking({
    required this.id,
    required this.orderId,
    required this.status,
    required this.message,
    this.latitude,
    this.longitude,
    required this.createdAt,
  });

  factory OrderTracking.fromJson(Map<String, dynamic> json) => OrderTracking(
        id: json['id'] as int,
        orderId: json['order_id'] as int,
        status: json['status'] as String,
        message: json['message'] ?? '',
        latitude: (json['latitude'] as num?)?.toDouble(),
        longitude: (json['longitude'] as num?)?.toDouble(),
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class OrderService {
  final _api = ApiClient();

  /// GET /api/orders?orderId=...
  Future<OyaOrder?> getOrderById(int orderId) async {
    final data = await _api.get('/api/orders', params: {'orderId': orderId.toString()});
    if (data == null) return null;
    return OyaOrder.fromJson(data as Map<String, dynamic>);
  }

  /// GET /api/orders?userId=...&status=...
  Future<List<OyaOrder>> getUserOrders(int userId, {String? status}) async {
    final params = {'userId': userId.toString()};
    if (status != null) params['status'] = status;
    final data = await _api.get('/api/orders', params: params);
    final list = data as List<dynamic>;
    return list.map((e) => OyaOrder.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// POST /api/orders — create new order
  Future<OyaOrder> createOrder({
    required int userId,
    required String orderType,
    required String pickupAddress,
    required double pickupLatitude,
    required double pickupLongitude,
    required String dropoffAddress,
    required double dropoffLatitude,
    required double dropoffLongitude,
    String? vehicleType,
    double? distanceKm,
    double? baseFare,
    double tipAmount = 0,
    required double totalAmount,
    required String paymentMethod,
    String? notes,
  }) async {
    final data = await _api.post('/api/orders', {
      'userId': userId,
      'orderType': orderType,
      'pickupAddress': pickupAddress,
      'pickupLatitude': pickupLatitude,
      'pickupLongitude': pickupLongitude,
      'dropoffAddress': dropoffAddress,
      'dropoffLatitude': dropoffLatitude,
      'dropoffLongitude': dropoffLongitude,
      if (vehicleType != null) 'vehicleType': vehicleType,
      if (distanceKm != null) 'distanceKm': distanceKm,
      if (baseFare != null) 'baseFare': baseFare,
      'tipAmount': tipAmount,
      'totalAmount': totalAmount,
      'paymentMethod': paymentMethod,
      if (notes != null) 'notes': notes,
    });
    return OyaOrder.fromJson(data as Map<String, dynamic>);
  }

  /// PATCH /api/orders — update status
  Future<OyaOrder> updateOrderStatus({
    required int orderId,
    required String status,
    double? latitude,
    double? longitude,
    String? message,
  }) async {
    final data = await _api.patch('/api/orders', {
      'orderId': orderId,
      'status': status,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (message != null) 'message': message,
    });
    return OyaOrder.fromJson(data as Map<String, dynamic>);
  }

  // ── Tracking ──────────────────────────────────────────────────────────────

  /// GET /api/orders/tracking?orderId=...
  Future<List<OrderTracking>> getTracking(int orderId) async {
    final data = await _api.get('/api/orders/tracking', params: {'orderId': orderId.toString()});
    final list = data as List<dynamic>;
    return list.map((e) => OrderTracking.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// POST /api/orders/tracking — update driver location
  Future<void> updateLocation({
    required int orderId,
    required double latitude,
    required double longitude,
    String status = 'in_transit',
    String message = 'Driver location updated',
  }) async {
    await _api.post('/api/orders/tracking', {
      'orderId': orderId,
      'latitude': latitude,
      'longitude': longitude,
      'status': status,
      'message': message,
    });
  }
}
