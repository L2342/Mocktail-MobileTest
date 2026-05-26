import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class CalculatorService {
  final http.Client client;

  // En web usa localhost. En emulador Android usa 10.0.2.2 para alcanzar el host.
  String get _baseHost =>
      kIsWeb ? 'http://127.0.0.1:5000' : 'http://10.0.2.2:5000';

  CalculatorService({required this.client});

  String _endpointForOperacion(String op) {
    switch (op.toLowerCase()) {
      case 'suma':
        return '/calcular/suma';
      case 'resta':
        return '/calcular/resta';
      case 'multiplicacion':
        return '/calcular/multiplicacion';
      case 'division':
        return '/calcular/division';
      default:
        throw Exception('Operacion no soportada: $op');
    }
  }

  Future<double> procesarOperacion(double n1, double n2, String op) async {
    try {
      final String endpoint = _endpointForOperacion(op);

      final response = await client.post(
        Uri.parse('$_baseHost$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'num1': n1,
          'num2': n2,
        }),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> bodyParsed = jsonDecode(response.body);
        return (bodyParsed['resultado'] as num).toDouble();
      } else {
        final Map<String, dynamic> errParsed = jsonDecode(response.body);
        throw Exception(errParsed['error'] ?? 'Error desconocido del servidor');
      }
    } catch (e) {
      throw Exception('Fallo en la comunicacion con la API: $e');
    }
  }
}
