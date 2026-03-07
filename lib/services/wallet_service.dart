// Flutter equivalent of /api/wallet/route.ts + /api/transactions/route.ts
// Handles: balance GET, wallet POST (add/withdraw), transactions GET

import 'api_client.dart';

class WalletTransaction {
  final int id;
  final int userId;
  final String transactionType; // 'deposit', 'withdrawal', 'payment'
  final double amount;
  final double balanceAfter;
  final String description;
  final String reference;
  final String status;
  final DateTime createdAt;

  const WalletTransaction({
    required this.id,
    required this.userId,
    required this.transactionType,
    required this.amount,
    required this.balanceAfter,
    required this.description,
    required this.reference,
    required this.status,
    required this.createdAt,
  });

  factory WalletTransaction.fromJson(Map<String, dynamic> json) =>
      WalletTransaction(
        id: json['id'] as int,
        userId: json['user_id'] as int,
        transactionType: json['transaction_type'] as String,
        amount: (json['amount'] ?? 0).toDouble(),
        balanceAfter: (json['balance_after'] ?? 0).toDouble(),
        description: json['description'] ?? '',
        reference: json['reference'] ?? '',
        status: json['status'] ?? 'completed',
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class WalletService {
  final _api = ApiClient();

  /// GET /api/wallet?userId=...  → returns current balance
  Future<double> getBalance(int userId) async {
    final data = await _api.get('/api/wallet', params: {'userId': userId.toString()});
    return (data['balance'] ?? 0).toDouble();
  }

  /// POST /api/wallet — add money (deposit) or withdraw
  /// [type] = 'deposit' | 'withdrawal' | 'payment'
  /// [amount] positive = add, negative = deduct
  Future<double> updateWallet({
    required int userId,
    required double amount,
    required String type,
    String? description,
    String? paymentMethod,
  }) async {
    final data = await _api.post('/api/wallet', {
      'userId': userId,
      'amount': amount,
      'type': type,
      if (description != null) 'description': description,
      if (paymentMethod != null) 'paymentMethod': paymentMethod,
    });
    return (data['balance'] ?? 0).toDouble();
  }

  /// GET /api/transactions?userId=...  → list of transactions
  Future<List<WalletTransaction>> getTransactions(int userId) async {
    final data = await _api.get('/api/transactions', params: {'userId': userId.toString()});
    final list = data as List<dynamic>;
    return list.map((e) => WalletTransaction.fromJson(e as Map<String, dynamic>)).toList();
  }
}
