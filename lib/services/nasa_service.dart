import 'dart:convert';
import 'package:rigel_voyager_app/config/endpoints.dart';
import 'package:http/http.dart' as http;
import '../models/asteroid.dart';

class NasaService {
  static const _baseUrl = '${ApiConstants.rigelapi}/nasa/asteroids/data';

  NasaService();

  Future<List<Asteroid>> fetchAsteroids() async {
    final res = await http.get(
      Uri.parse(_baseUrl),
      headers: const {
        'ngrok-skip-browser-warning': 'true',
      },
    );
    if (res.statusCode != 200) throw Exception('Erro ao carregar asteroides');
    final body = json.decode(res.body) as Map<String, dynamic>;
    final list = body['near_earth_objects'] as List;
    return list.map((e) => Asteroid.fromJson(e)).toList();
  }
}
