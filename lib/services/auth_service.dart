import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';
import 'package:jwt_decode/jwt_decode.dart';
import 'package:http/http.dart' as https;
import 'package:rigel_voyager_app/config/endpoints.dart';

class AuthService with ChangeNotifier {
  final _storage = const FlutterSecureStorage();
  String? _accessToken;
  String? _refreshToken;
  bool   _rememberMe = false;

  bool get isAuthenticated => _accessToken != null;

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<void> loadToken() async {
    _accessToken  = await _storage.read(key: 'accessToken');
    _refreshToken = await _storage.read(key: 'refreshToken');
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String user, String pass, bool rememberMe) async {
    final res = await https.post(
      Uri.parse('${ApiConstants.rigelapi}/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'username': user,
        'password': pass,
        'rememberMe': rememberMe,
      }),
    );
    if (res.statusCode == 201 || res.statusCode == 200) {
      final data = jsonDecode(res.body);
      _accessToken  = data['accessToken'];
      _refreshToken = data['refreshToken'];
      _rememberMe   = rememberMe;

      await _storage.write(key: 'accessToken', value: _accessToken);
      if (rememberMe) {
        await _storage.write(key: 'refreshToken', value: _refreshToken);
      } else {
        await _storage.delete(key: 'refreshToken');
      }

      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String username, String password) async {
    final response = await https.post(
      Uri.parse('${ApiConstants.rigelapi}/auth/register'),
      headers: {
        'Content-Type': 'application/json',
        "ngrok-skip-browser-warning": "true",
      },
      body: jsonEncode({'username': username, 'password': password}),
    );
    return response.statusCode == 201;
  }

  Future<bool> _tryRefresh() async {
    final res = await https.post(
      Uri.parse('${ApiConstants.rigelapi}/auth/refresh'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'refreshToken': _refreshToken}),
    );
    if (res.statusCode == 200 || res.statusCode == 201) {
      final data = jsonDecode(res.body);
      _accessToken  = data['accessToken'];
      _refreshToken = data['refreshToken'];
      await _storage.write(key: 'accessToken', value: _accessToken);
      if (_rememberMe) {
        await _storage.write(key: 'refreshToken', value: _refreshToken);
      }
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<String?> getToken() async {
    if (_accessToken == null) {
      await loadToken();
    }
    if (_accessToken == null) return null;

    DateTime? exp = Jwt.getExpiryDate(_accessToken!);
    if (exp != null && DateTime.now().isAfter(exp)) {
      if (_refreshToken != null) {
        final ok = await _tryRefresh();
        if (!ok) {
          await logout();
          return null;
        }
      } else {
        await logout();
        return null;
      }
    }
    return _accessToken;
  }

  Future<void> logout() async {
    _accessToken  = null;
    _refreshToken = null;
    _rememberMe   = false;
    await _storage.delete(key: 'accessToken');
    await _storage.delete(key: 'refreshToken');
    notifyListeners();
  }
}
