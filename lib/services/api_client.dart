import 'dart:convert';
import 'package:http/http.dart' as http;

/// Central HTTP client for all OYA API calls.
/// Mirrors the Next.js API route structure: /api/...
class ApiClient {
  // Change this to your deployed backend URL in production
  static const String baseUrl = 'https://your-oya-api.com';

  static final ApiClient _instance = ApiClient._internal();
  factory ApiClient() => _instance;
  ApiClient._internal();

  final http.Client _client = http.Client();

  // ── GET ──────────────────────────────────────────────────────────────────

  Future<dynamic> get(String path, {Map<String, String>? params}) async {
    final uri = _buildUri(path, params);
    final response = await _client.get(uri, headers: _headers());
    return _parse(response);
  }

  // ── POST ─────────────────────────────────────────────────────────────────

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final uri = _buildUri(path, null);
    final response = await _client.post(
      uri,
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _parse(response);
  }

  // ── PATCH ────────────────────────────────────────────────────────────────

  Future<dynamic> patch(String path, Map<String, dynamic> body) async {
    final uri = _buildUri(path, null);
    final response = await _client.patch(
      uri,
      headers: _headers(),
      body: jsonEncode(body),
    );
    return _parse(response);
  }

  // ── DELETE ───────────────────────────────────────────────────────────────

  Future<dynamic> delete(String path, {Map<String, String>? params}) async {
    final uri = _buildUri(path, params);
    final response = await _client.delete(uri, headers: _headers());
    return _parse(response);
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  Uri _buildUri(String path, Map<String, String>? params) {
    final base = Uri.parse('$baseUrl$path');
    if (params == null || params.isEmpty) return base;
    return base.replace(queryParameters: params);
  }

  Map<String, String> _headers() => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  dynamic _parse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (response.body.isEmpty) return null;
      return jsonDecode(response.body);
    }
    final err = response.body.isNotEmpty
        ? (jsonDecode(response.body)['error'] ?? 'Request failed')
        : 'Request failed (${response.statusCode})';
    throw ApiException(err, response.statusCode);
  }
}

class ApiException implements Exception {
  final String message;
  final int statusCode;
  const ApiException(this.message, this.statusCode);

  @override
  String toString() => 'ApiException($statusCode): $message';
}
