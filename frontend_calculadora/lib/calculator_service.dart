import 'dart:convert';

import 'package:http/http.dart' as http;

class CalculatorService {
  final http.Client client;

  // Nota: 10.0.2.2 es el puente por defecto de red si usa el emulador Android.
  // Si usa un dispositivo real, cambie esta direccion por la IP local de su PC.
  final String _baseUrl = 'http://10.0.2.2:5000/calcular';

  CalculatorService({required this.client});

  Future<double> procesarOperacion(double n1, double n2, String op) async {
    try {
      final response = await client.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'num1': n1,
          'num2': n2,
          'operacion': op,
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
