import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:rigel_voyager_app/config/endpoints.dart';
import 'package:rigel_voyager_app/services/settings_service.dart';

class ApodService {
  final SettingsService _settingsService;

  ApodService(this._settingsService);

  Future<Map<String, dynamic>> fetchApod([DateTime? date]) async {
    final lang = _settingsService.language;
    final Uri url;

    if (date == null) {
      url = Uri.parse('${ApiConstants.rigelapi}/nasa/apod?lang=$lang');
    } else {
      final formattedDate = DateFormat('yyyy-MM-dd').format(date);
      url = Uri.parse(
          '${ApiConstants.rigelapi}/nasa/apod/history?date=$formattedDate&lang=$lang');
    }

    final response = await http.get(
      url,
      headers: const {"ngrok-skip-browser-warning": "true"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (date == null) {
        return data as Map<String, dynamic>;
      } else {
        final apods = data as List<dynamic>;
        if (apods.isNotEmpty) {
          return apods.first as Map<String, dynamic>;
        } else {
          throw Exception('Nenhuma imagem encontrada para a data selecionada.');
        }
      }
    } else {
      throw Exception('Falha ao carregar os dados do APOD.');
    }
  }
}