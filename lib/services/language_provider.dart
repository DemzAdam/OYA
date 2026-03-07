// Flutter equivalent of useTranslation.ts (Zustand persist store)
// Uses ChangeNotifier + SharedPreferences for state + persistence
// Default language: French (fr) — same as useTranslation.ts default

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'i18n.dart';

class LanguageProvider extends ChangeNotifier {
  static const _prefKey = 'oya-language'; // matches Zustand persist name

  OyaLanguage _language = OyaLanguage.fr; // default: French (Niger)
  OyaTranslation _t = getTranslation(OyaLanguage.fr);

  OyaLanguage get language => _language;
  OyaTranslation get t => _t;

  /// Call once at app startup (in main.dart before runApp)
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_prefKey);
    if (saved != null) {
      final lang = _fromString(saved);
      _language = lang;
      _t = getTranslation(lang);
    }
  }

  /// Change language and persist the choice
  Future<void> setLanguage(OyaLanguage lang) async {
    _language = lang;
    _t = getTranslation(lang);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_prefKey, _toString(lang));
  }

  // ── helpers ──────────────────────────────────────────────────────────────

  static String _toString(OyaLanguage lang) {
    switch (lang) {
      case OyaLanguage.fr: return 'fr';
      case OyaLanguage.ar: return 'ar';
      case OyaLanguage.ha: return 'ha';
      case OyaLanguage.sw: return 'sw';
      case OyaLanguage.am: return 'am';
      case OyaLanguage.yo: return 'yo';
      case OyaLanguage.ig: return 'ig';
      case OyaLanguage.zu: return 'zu';
      case OyaLanguage.so: return 'so';
      case OyaLanguage.en: return 'en';
    }
  }

  static OyaLanguage _fromString(String s) {
    switch (s) {
      case 'fr': return OyaLanguage.fr;
      case 'ar': return OyaLanguage.ar;
      case 'ha': return OyaLanguage.ha;
      case 'sw': return OyaLanguage.sw;
      case 'am': return OyaLanguage.am;
      case 'yo': return OyaLanguage.yo;
      case 'ig': return OyaLanguage.ig;
      case 'zu': return OyaLanguage.zu;
      case 'so': return OyaLanguage.so;
      default:   return OyaLanguage.en;
    }
  }
}
