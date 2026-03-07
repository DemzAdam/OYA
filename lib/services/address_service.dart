// Flutter equivalent of /api/saved-addresses/route.ts
// Handles: GET (by userId), POST (create), DELETE (by id)

import 'api_client.dart';

class SavedAddress {
  final int id;
  final int userId;
  final String label; // e.g. 'Home', 'Work'
  final String address;
  final double latitude;
  final double longitude;
  final DateTime createdAt;

  const SavedAddress({
    required this.id,
    required this.userId,
    required this.label,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.createdAt,
  });

  factory SavedAddress.fromJson(Map<String, dynamic> json) => SavedAddress(
        id: json['id'] as int,
        userId: json['user_id'] as int,
        label: json['label'] as String,
        address: json['address'] as String,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class AddressService {
  final _api = ApiClient();

  Future<List<SavedAddress>> getAddresses(int userId) async {
    final data = await _api.get('/api/saved-addresses', params: {'userId': userId.toString()});
    final list = data as List<dynamic>;
    return list.map((e) => SavedAddress.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<SavedAddress> addAddress({
    required int userId,
    required String label,
    required String address,
    required double latitude,
    required double longitude,
  }) async {
    final data = await _api.post('/api/saved-addresses', {
      'userId': userId,
      'label': label,
      'address': address,
      'latitude': latitude,
      'longitude': longitude,
    });
    return SavedAddress.fromJson(data as Map<String, dynamic>);
  }

  Future<void> deleteAddress(int id) async {
    await _api.delete('/api/saved-addresses', params: {'id': id.toString()});
  }
}
