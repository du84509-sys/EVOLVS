import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthApiException implements Exception {
  final String message;
  final int statusCode;
  AuthApiException(this.message, this.statusCode);

  @override
  String toString() => message;
}

class AuthApiService {
  static const String baseUrl = 'https://api.evolvs.in';

  static const String _tokenKey = 'auth_token';

  final http.Client _client;
  final FlutterSecureStorage _storage;

  AuthApiService({
    http.Client? client,
    FlutterSecureStorage? storage,
  })  : _client = client ?? http.Client(),
        _storage = storage ?? const FlutterSecureStorage();

  // REGISTER
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
  }) async {
    return _post(
      '/api/auth/register',
      {
        'email': email,
        'password': password,
      },
    );
  }

  // LOGIN
  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    final response = await _post(
      '/api/auth/login',
      {
        'email': email,
        'password': password,
      },
    );

    final token = _findToken(response);
    if (token != null) {
      await _storage.write(key: _tokenKey, value: token);
    }

    return response;
  }

  // COMMON POST REQUEST
  Future<Map<String, dynamic>> _post(
      String endpoint,
      Map<String, dynamic> body,
      ) async {
    try {
      final response = await _client.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      if (response.statusCode >= 500 ||
          response.headers['content-type']?.toLowerCase().contains('text/html') == true) {
        throw AuthApiException(
          'The authentication service is temporarily unavailable. Please try again later.',
          response.statusCode,
        );
      }

      final dynamic decoded;

      try {
        decoded = response.body.isEmpty
            ? <String, dynamic>{}
            : jsonDecode(response.body);
      } on FormatException {
        throw AuthApiException(
          'The authentication service returned an invalid response. Please try again later.',
          response.statusCode,
        );
      }

      final result = decoded is Map<String, dynamic>
          ? decoded
          : {'data': decoded};

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return result;
      } else {
        throw AuthApiException(
          result['message']?.toString() ??
              result['error']?.toString() ??
              'Request failed (${response.statusCode}).',
          response.statusCode,
        );
      }
    } on AuthApiException {
      rethrow;
    } catch (_) {
      throw AuthApiException(
        'Unable to reach the authentication service. Please check your connection and try again.',
        0,
      );
    }
  }

  // FIND TOKEN IN LOGIN RESPONSE
  String? _findToken(dynamic value) {
    if (value is Map) {
      for (final entry in value.entries) {
        final key = entry.key.toString().toLowerCase();
        if ((key.contains('token') || key == 'access_token' || key == 'jwt') &&
            entry.value is String) {
          return entry.value as String;
        }
      }

      for (final nestedValue in value.values) {
        final token = _findToken(nestedValue);

        if (token != null) {
          return token;
        }
      }
    } else if (value is List) {
      for (final item in value) {
        final token = _findToken(item);

        if (token != null) {
          return token;
        }
      }
    }
    return null;
  }

  // GET STORED TOKEN
  Future<String?> getToken() async {
    return _storage.read(key: _tokenKey);
  }

  static const String _onboardingKey = 'has_completed_onboarding';

  Future<bool> hasCompletedOnboarding() async {
    final val = await _storage.read(key: _onboardingKey);
    return val == 'true';
  }

  Future<void> setCompletedOnboarding() async {
    await _storage.write(key: _onboardingKey, value: 'true');
  }

  // LOGOUT
  Future<void> logout() async {
    await _storage.delete(key: _tokenKey);
  }

  // CLOSE HTTP CLIENT
  void dispose() {
    _client.close();
  }
}
