import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'calculator_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Laboratorio',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const CalculadoraScreen(),
    );
  }
}

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() =>
      _CalculadoraScreenState();
}

class _CalculadoraScreenState
    extends State<CalculadoraScreen> {

  final TextEditingController _num1Controller =
      TextEditingController();

  final TextEditingController _num2Controller =
      TextEditingController();

  // Inyección real del cliente http estándar
  final CalculatorService _service =
      CalculatorService(
    client: http.Client(),
  );

  String _resultadoPantalla = "Resultado: -";

  void _solicitarCalculo(String operacion) async {

    final double? n1 =
        double.tryParse(_num1Controller.text);

    final double? n2 =
        double.tryParse(_num2Controller.text);

    if (n1 == null || n2 == null) {
      setState(() {
        _resultadoPantalla =
            "Error: Ingrese números válidos";
      });
      return;
    }

    try {

      final res =
          await _service.procesarOperacion(
        n1,
        n2,
        operacion,
      );

      setState(() {
        _resultadoPantalla =
            "Resultado: $res";
      });

    } catch (e) {

      setState(() {
        _resultadoPantalla =
            e.toString().replaceAll(
          'Exception:',
          '',
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculadora Distribuida',
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children: [

            TextField(
              controller: _num1Controller,
              keyboardType:
                  TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Primer Número',
              ),
            ),

            TextField(
              controller: _num2Controller,
              keyboardType:
                  TextInputType.number,

              decoration: const InputDecoration(
                labelText: 'Segundo Número',
              ),
            ),

            const SizedBox(height: 25),

            Text(
              _resultadoPantalla,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Wrap(
              spacing: 12,

              children: [

                ElevatedButton(
                  onPressed: () =>
                      _solicitarCalculo('suma'),
                  child: const Text('+'),
                ),

                ElevatedButton(
                  onPressed: () =>
                      _solicitarCalculo('resta'),
                  child: const Text('-'),
                ),

                ElevatedButton(
                  onPressed: () =>
                      _solicitarCalculo(
                          'multiplicacion'),
                  child: const Text('*'),
                ),

                ElevatedButton(
                  onPressed: () =>
                      _solicitarCalculo(
                          'division'),
                  child: const Text('/'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}