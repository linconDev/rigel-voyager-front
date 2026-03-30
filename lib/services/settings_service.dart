// lib/services/settings_service.dart
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SettingsService extends ChangeNotifier {
  final FlutterSecureStorage _storage;
  String _language = 'en';
  double _textScaleFactor = 1.0;
  ThemeMode _themeMode = ThemeMode.system;

  SettingsService(this._storage) {
    _loadLanguage();
    _loadTextScaleFactor();
    _loadThemeMode();
  }

  String get language => _language;
  double get textScaleFactor => _textScaleFactor;
  ThemeMode get themeMode => _themeMode;

  Future<void> setLanguage(String value) async {
    if (_language != value) {
      _language = value;
      await _storage.write(key: 'language', value: value);
      notifyListeners();
    }
  }

  Future<void> setTextScaleFactor(double value) async {
    if (_textScaleFactor != value) {
      _textScaleFactor = value;
      await _storage.write(key: 'textScaleFactor', value: value.toString());
      notifyListeners();
    }
  }

  Future<void> setThemeMode(ThemeMode value) async {
    if (_themeMode != value) {
      _themeMode = value;
      await _storage.write(key: 'themeMode', value: value.name);
      notifyListeners();
    }
  }

  Future<void> _loadLanguage() async {
    final lang = await _storage.read(key: 'language');
    if (lang != null) {
      _language = lang;
    }
    notifyListeners();
  }

  Future<void> _loadTextScaleFactor() async {
    final scale = await _storage.read(key: 'textScaleFactor');
    if (scale != null) {
      _textScaleFactor = double.tryParse(scale) ?? 1.0;
    }
    notifyListeners();
  }

  Future<void> _loadThemeMode() async {
    final mode = await _storage.read(key: 'themeMode');
    switch (mode) {
      case 'light':
        _themeMode = ThemeMode.light;
        break;
      case 'dark':
        _themeMode = ThemeMode.dark;
        break;
      default:
        _themeMode = ThemeMode.system;
    }
    notifyListeners();
  }

  Future<String> updateSettings(String newLang) async {
    if (newLang == _language) {
      return 'Nenhuma alteração detectada';
    }
    await setLanguage(newLang);
    return 'Configurações atualizadas com sucesso';
  }
}
