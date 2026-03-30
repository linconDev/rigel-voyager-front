import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:rigel_voyager_front/models/asteroid.dart';
import 'package:rigel_voyager_front/services/apod_service.dart';
import 'package:rigel_voyager_front/services/home_widget_service.dart';
import 'package:rigel_voyager_front/services/nasa_service.dart';

import 'services/auth_service.dart';
import 'services/settings_service.dart';

// Provider para acesso ao storage (tokens)
final secureStorageProvider = Provider<FlutterSecureStorage>((_) {
  return const FlutterSecureStorage();
});

final authServiceProvider =
    ChangeNotifierProvider<AuthService>((ref) => AuthService()..loadToken());

final settingsServiceProvider = ChangeNotifierProvider<SettingsService>((ref) {
  final storage = ref.watch(secureStorageProvider);
  return SettingsService(storage);
});

final homeWidgetServiceProvider = Provider<HomeWidgetService>((ref) {
  return HomeWidgetService();
});

// APOD Service
final apodServiceProvider = Provider<ApodService>((ref) {
  final settingsService = ref.watch(settingsServiceProvider);
  return ApodService(settingsService);
});

// APOD Data Provider
final apodProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, DateTime?>((ref, date) {
  final apodService = ref.watch(apodServiceProvider);
  return apodService.fetchApod(date);
});

// APOD Image Provider
final apodImageProvider =
    FutureProvider.autoDispose.family<Uint8List, String>((ref, url) async {
  final res = await http.get(
    Uri.parse(url),
    headers: const {"ngrok-skip-browser-warning": "true"},
  );
  if (res.statusCode == 200 &&
      (res.headers['content-type']?.startsWith('image/') ?? false)) {
    return res.bodyBytes;
  }
  throw Exception('Falha ao carregar imagem');
});

// Service da NASA
final nasaServiceProvider = Provider((ref) {
  return NasaService();
});
// FutureProvider para lista de asteroides
final asteroidListProvider = FutureProvider<List<Asteroid>>((ref) {
  final service = ref.watch(nasaServiceProvider);
  return service.fetchAsteroids();
});
