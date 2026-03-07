// Flutter equivalent of /api/partners/route.ts + /api/earnings/route.ts
// Handles: GET/POST/PATCH partners, GET/POST earnings

import 'api_client.dart';

class OyaPartner {
  final int id;
  final int userId;
  final String partnerType; // 'driver' | 'merchant' | 'fleet'
  final String? businessName;
  final String status; // 'pending' | 'active' | 'suspended'
  final String verificationStatus; // 'pending' | 'verified' | 'rejected'
  final String? availabilityStatus; // 'online' | 'offline'
  final Map<String, dynamic> documents;
  final Map<String, dynamic>? vehicleInfo;
  final Map<String, dynamic> bankInfo;
  final DateTime createdAt;

  const OyaPartner({
    required this.id,
    required this.userId,
    required this.partnerType,
    this.businessName,
    required this.status,
    required this.verificationStatus,
    this.availabilityStatus,
    required this.documents,
    this.vehicleInfo,
    required this.bankInfo,
    required this.createdAt,
  });

  factory OyaPartner.fromJson(Map<String, dynamic> json) => OyaPartner(
        id: json['id'] as int,
        userId: json['user_id'] as int,
        partnerType: json['partner_type'] as String,
        businessName: json['business_name'] as String?,
        status: json['status'] as String,
        verificationStatus: json['verification_status'] as String,
        availabilityStatus: json['availability_status'] as String?,
        documents: (json['documents'] as Map<String, dynamic>?) ?? {},
        vehicleInfo: json['vehicle_info'] as Map<String, dynamic>?,
        bankInfo: (json['bank_info'] as Map<String, dynamic>?) ?? {},
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class PartnerEarning {
  final int id;
  final int partnerId;
  final int orderId;
  final double amount;
  final double commissionRate;
  final double commissionAmount;
  final double netEarnings;
  final String paymentStatus; // 'pending' | 'paid'
  final DateTime createdAt;

  const PartnerEarning({
    required this.id,
    required this.partnerId,
    required this.orderId,
    required this.amount,
    required this.commissionRate,
    required this.commissionAmount,
    required this.netEarnings,
    required this.paymentStatus,
    required this.createdAt,
  });

  factory PartnerEarning.fromJson(Map<String, dynamic> json) => PartnerEarning(
        id: json['id'] as int,
        partnerId: json['partner_id'] as int,
        orderId: json['order_id'] as int,
        amount: (json['amount'] ?? 0).toDouble(),
        commissionRate: (json['commission_rate'] ?? 0.15).toDouble(),
        commissionAmount: (json['commission_amount'] ?? 0).toDouble(),
        netEarnings: (json['net_earnings'] ?? 0).toDouble(),
        paymentStatus: json['payment_status'] ?? 'pending',
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class EarningsStats {
  final double totalEarned;
  final double pendingEarnings;
  final double paidEarnings;
  final int totalOrders;

  const EarningsStats({
    required this.totalEarned,
    required this.pendingEarnings,
    required this.paidEarnings,
    required this.totalOrders,
  });

  factory EarningsStats.fromJson(Map<String, dynamic> json) => EarningsStats(
        totalEarned: (json['total_earned'] ?? 0).toDouble(),
        pendingEarnings: (json['pending_earnings'] ?? 0).toDouble(),
        paidEarnings: (json['paid_earnings'] ?? 0).toDouble(),
        totalOrders: int.tryParse(json['total_orders']?.toString() ?? '0') ?? 0,
      );
}

class PartnerService {
  final _api = ApiClient();

  // ── Partner CRUD ──────────────────────────────────────────────────────────

  Future<OyaPartner?> getPartnerByUserId(int userId) async {
    final data = await _api.get('/api/partners', params: {'userId': userId.toString()});
    if (data == null) return null;
    return OyaPartner.fromJson(data as Map<String, dynamic>);
  }

  Future<OyaPartner?> getPartnerById(int partnerId) async {
    final data = await _api.get('/api/partners', params: {'partnerId': partnerId.toString()});
    if (data == null) return null;
    return OyaPartner.fromJson(data as Map<String, dynamic>);
  }

  /// POST /api/partners — apply to become a partner
  Future<OyaPartner> createPartner({
    required int userId,
    required String partnerType,
    String? businessName,
    required Map<String, dynamic> documents,
    Map<String, dynamic>? vehicleInfo,
    required Map<String, dynamic> bankInfo,
  }) async {
    final data = await _api.post('/api/partners', {
      'userId': userId,
      'partnerType': partnerType,
      if (businessName != null) 'businessName': businessName,
      'documents': documents,
      if (vehicleInfo != null) 'vehicleInfo': vehicleInfo,
      'bankInfo': bankInfo,
    });
    return OyaPartner.fromJson(data as Map<String, dynamic>);
  }

  /// PATCH /api/partners — update status/availability
  Future<OyaPartner> updatePartner({
    required int partnerId,
    String? status,
    String? verificationStatus,
    String? availabilityStatus,
    Map<String, dynamic>? documents,
    Map<String, dynamic>? vehicleInfo,
    Map<String, dynamic>? bankInfo,
  }) async {
    final data = await _api.patch('/api/partners', {
      'partnerId': partnerId,
      if (status != null) 'status': status,
      if (verificationStatus != null) 'verificationStatus': verificationStatus,
      if (availabilityStatus != null) 'availabilityStatus': availabilityStatus,
      if (documents != null) 'documents': documents,
      if (vehicleInfo != null) 'vehicleInfo': vehicleInfo,
      if (bankInfo != null) 'bankInfo': bankInfo,
    });
    return OyaPartner.fromJson(data as Map<String, dynamic>);
  }

  // ── Earnings ──────────────────────────────────────────────────────────────

  Future<({List<PartnerEarning> earnings, EarningsStats stats})>
      getEarnings(int partnerId) async {
    final data = await _api.get('/api/earnings', params: {'partnerId': partnerId.toString()});
    final earningsList = (data['earnings'] as List<dynamic>)
        .map((e) => PartnerEarning.fromJson(e as Map<String, dynamic>))
        .toList();
    final stats = EarningsStats.fromJson(data['stats'] as Map<String, dynamic>);
    return (earnings: earningsList, stats: stats);
  }

  Future<PartnerEarning> recordEarning({
    required int partnerId,
    required int orderId,
    required double amount,
    double commissionRate = 0.15,
  }) async {
    final data = await _api.post('/api/earnings', {
      'partnerId': partnerId,
      'orderId': orderId,
      'amount': amount,
      'commissionRate': commissionRate,
    });
    return PartnerEarning.fromJson(data as Map<String, dynamic>);
  }
}
