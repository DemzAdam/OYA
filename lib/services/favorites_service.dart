// Flutter equivalent of /api/favorites/route.ts
// Handles: GET (by userId/itemType), POST (add), DELETE (remove)

import 'api_client.dart';

class FavoriteItem {
  final int id;
  final int userId;
  final String itemType; // 'restaurant' | 'service'
  final String itemId;
  final String itemName;
  final String itemImage;
  final Map<String, dynamic> itemData; // e.g. {rating: 4.5}
  final DateTime createdAt;

  const FavoriteItem({
    required this.id,
    required this.userId,
    required this.itemType,
    required this.itemId,
    required this.itemName,
    required this.itemImage,
    required this.itemData,
    required this.createdAt,
  });

  factory FavoriteItem.fromJson(Map<String, dynamic> json) => FavoriteItem(
        id: json['id'] as int,
        userId: json['user_id'] as int,
        itemType: json['item_type'] as String,
        itemId: json['item_id'] as String,
        itemName: json['item_name'] as String,
        itemImage: json['item_image'] ?? '',
        itemData: (json['item_data'] as Map<String, dynamic>?) ?? {},
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );
}

class FavoritesService {
  final _api = ApiClient();

  /// GET /api/favorites?userId=...&itemType=...
  Future<List<FavoriteItem>> getFavorites(int userId, {String? itemType}) async {
    final params = {'userId': userId.toString()};
    if (itemType != null) params['itemType'] = itemType;
    final data = await _api.get('/api/favorites', params: params);
    final list = data as List<dynamic>;
    return list.map((e) => FavoriteItem.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// POST /api/favorites — add to favorites
  Future<FavoriteItem?> addFavorite({
    required int userId,
    required String itemType,
    required String itemId,
    required String itemName,
    String itemImage = '',
    Map<String, dynamic> itemData = const {},
  }) async {
    final data = await _api.post('/api/favorites', {
      'userId': userId,
      'itemType': itemType,
      'itemId': itemId,
      'itemName': itemName,
      'itemImage': itemImage,
      'itemData': itemData,
    });
    if (data == null || data['message'] == 'Already favorited') return null;
    return FavoriteItem.fromJson(data as Map<String, dynamic>);
  }

  /// DELETE /api/favorites?userId=...&itemType=...&itemId=...
  Future<void> removeFavorite({
    required int userId,
    required String itemType,
    required String itemId,
  }) async {
    await _api.delete('/api/favorites', params: {
      'userId': userId.toString(),
      'itemType': itemType,
      'itemId': itemId,
    });
  }
}
