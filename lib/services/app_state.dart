// Central app session state — replaces localStorage.getItem('userId') pattern
// used throughout the Next.js codebase. Wraps SharedPreferences.

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppState extends ChangeNotifier {
  static const _keyUserId = 'userId';
  static const _keyUserName = 'userName';
  static const _keyUserEmail = 'userEmail';
  static const _keyUserPhone = 'userPhone';

  int? _userId;
  String? _userName;
  String? _userEmail;
  String? _userPhone;

  int? get userId => _userId;
  String? get userName => _userName;
  String? get userEmail => _userEmail;
  String? get userPhone => _userPhone;
  bool get isLoggedIn => _userId != null;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt(_keyUserId);
    if (id != null) {
      _userId = id;
      _userName = prefs.getString(_keyUserName);
      _userEmail = prefs.getString(_keyUserEmail);
      _userPhone = prefs.getString(_keyUserPhone);
      notifyListeners();
    }
  }

  Future<void> login({
    required int userId,
    String? name,
    String? email,
    String? phone,
  }) async {
    _userId = userId;
    _userName = name;
    _userEmail = email;
    _userPhone = phone;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyUserId, userId);
    if (name != null) await prefs.setString(_keyUserName, name);
    if (email != null) await prefs.setString(_keyUserEmail, email);
    if (phone != null) await prefs.setString(_keyUserPhone, phone);

    notifyListeners();
  }

  Future<void> logout() async {
    _userId = null;
    _userName = null;
    _userEmail = null;
    _userPhone = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_keyUserId);
    await prefs.remove(_keyUserName);
    await prefs.remove(_keyUserEmail);
    await prefs.remove(_keyUserPhone);

    notifyListeners();
  }
}
