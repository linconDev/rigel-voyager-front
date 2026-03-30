import 'package:http/http.dart' as http;
import 'auth_service.dart';

class ApiClient {
  final AuthService _auth;

  ApiClient(this._auth);

  Future<http.Response> get(Uri url) async {
    final token = await _auth.getToken();
    if (token == null) throw Exception('Não autenticado');
    return http.get(url, headers: {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
      'ngrok-skip-browser-warning': 'true',
    });
  }

  Future<http.Response> patch(Uri url, {Object? body}) async {
    final token = await _auth.getToken();
    if (token == null) throw Exception('Não autenticado');
    return http.patch(
      url,
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      body: body,
    );
  }
}
