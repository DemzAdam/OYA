// Flutter equivalent of /api/users/route.ts
// Handles: GET (by phone/email), POST (create), PATCH (update profile)

import 'api_client.dart';

class OyaUser {
  final int id;
  final String? name;
  final String? email;
  final String? phone;
  final String? profilePicture;
  final double walletBalance;
  final String? preferredLanguage;
  final String? country;
  final bool onboardingCompleted;

  const OyaUser({
    required this.id,
    this.name,
    this.email,
    this.phone,
    this.profilePicture,
    required this.walletBalance,
    this.preferredLanguage,
    this.country,
    required this.onboardingCompleted,
  });

  factory OyaUser.fromJson(Map<String, dynamic> json) => OyaUser(
        id: json['id'] as int,
        name: json['name'] as String?,
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        profilePicture: json['profile_picture'] as String?,
        walletBalance: (json['wallet_balance'] ?? 0).toDouble(),
        preferredLanguage: json['preferred_language'] as String?,
        country: json['country'] as String?,
        onboardingCompleted: json['onboarding_completed'] ?? false,
      );
}

class UserService {
  final _api = ApiClient();

  /// GET /api/users?phone=... or ?email=...
  Future<OyaUser?> getUserByPhone(String phone) async {
    final data = await _api.get('/api/users', params: {'phone': phone});
    if (data == null) return null;
    return OyaUser.fromJson(data as Map<String, dynamic>);
  }

  Future<OyaUser?> getUserByEmail(String email) async {
    final data = await _api.get('/api/users', params: {'email': email});
    if (data == null) return null;
    return OyaUser.fromJson(data as Map<String, dynamic>);
  }

  /// POST /api/users — create new user
  Future<OyaUser> createUser({
    String? name,
    String? email,
    String? phone,
  }) async {
    final data = await _api.post('/api/users', {
      if (name != null) 'name': name,
      if (email != null) 'email': email,
      if (phone != null) 'phone': phone,
    });
    return OyaUser.fromJson(data as Map<String, dynamic>);
  }

  /// PATCH /api/users — update profile
  Future<OyaUser> updateUser({
    required int id,
    String? name,
    String? profilePicture,
  }) async {
    final data = await _api.patch('/api/users', {
      'id': id,
      if (name != null) 'name': name,
      if (profilePicture != null) 'profile_picture': profilePicture,
    });
    return OyaUser.fromJson(data as Map<String, dynamic>);
  }

  /// POST /api/users/onboarding
  Future<OyaUser> completeOnboarding({
    required int userId,
    required String preferredLanguage,
    String? country,
    List<String> interestedFeatures = const [],
  }) async {
    final data = await _api.post('/api/users/onboarding', {
      'userId': userId,
      'preferredLanguage': preferredLanguage,
      'country': country,
      'interestedFeatures': interestedFeatures,
    });
    return OyaUser.fromJson(data as Map<String, dynamic>);
  }
}
