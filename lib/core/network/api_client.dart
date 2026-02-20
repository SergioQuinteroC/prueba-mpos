import 'dart:convert';

import 'package:http/http.dart' as http;

import '../error/exceptions.dart';

class ApiClient {
  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  final http.Client _client;
  static const _baseUrl = 'https://fakestoreapi.com';

  Future<List<Map<String, dynamic>>> getProducts() async {
    final uri = Uri.parse('$_baseUrl/products');
    http.Response response;

    try {
      response = await _client.get(uri);
    } catch (error) {
      throw NetworkException('No se pudo conectar con la API: $error');
    }

    if (response.statusCode != 200) {
      throw ServerException(
        'Error al obtener productos (${response.statusCode})',
      );
    }

    final decoded = jsonDecode(response.body);
    if (decoded is! List) {
      throw ServerException('Respuesta invalida de productos');
    }

    return decoded.map<Map<String, dynamic>>((item) {
      return Map<String, dynamic>.from(item as Map);
    }).toList();
  }
}
