import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:http/http.dart' as http;
import 'package:frontend_calculadora/calculator_service.dart';

// 1. Declarar el mock heredando de Mock
// e implementando el tipo objetivo
class MockHttpClient extends Mock
    implements http.Client {}

void main() {

  late CalculatorService service;
  late MockHttpClient mockClient;

  // Se ejecuta antes de cada test del bloque
  setUp(() {

    mockClient = MockHttpClient();

    service = CalculatorService(
      client: mockClient,
    );

    // Mocktail requiere registrar fallbacks
    // para objetos genéricos como Uri
    // si usamos any()
    registerFallbackValue(Uri());
  });

  group(
    'Pruebas Unitarias del Servicio de Calculadora con Mocks',
    () {

      test(
        'Operación SUMA exitosa retorna resultado esperado (200)',
        () async {

          // Arrange (Configurar mock)
          when(
            () => mockClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).thenAnswer(
            (_) async => http.Response(
              '{"resultado": 15.0}',
              200,
            ),
          );

          // Act (Ejecutar método real)
          final resultado =
              await service.procesarOperacion(
            10,
            5,
            'suma',
          );

          // Assert (Verificar condiciones)
          expect(resultado, 15.0);

          verify(
            () => mockClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).called(1);
        },
      );

      test(
        'Operación RESTA exitosa retorna resultado esperado (200)',
        () async {

          when(
            () => mockClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).thenAnswer(
            (_) async => http.Response(
              '{"resultado": 4.5}',
              200,
            ),
          );

          final resultado =
              await service.procesarOperacion(
            9,
            4.5,
            'resta',
          );

          expect(resultado, 4.5);
        },
      );

      test(
        'Operación MULTIPLICACIÓN exitosa retorna resultado esperado (200)',
        () async {

          when(
            () => mockClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).thenAnswer(
            (_) async => http.Response(
              '{"resultado": 50.0}',
              200,
            ),
          );

          final resultado =
              await service.procesarOperacion(
            10,
            5,
            'multiplicacion',
          );

          expect(resultado, 50.0);
        },
      );

      test(
        'Operación DIVISIÓN exitosa retorna resultado esperado (200)',
        () async {

          when(
            () => mockClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).thenAnswer(
            (_) async => http.Response(
              '{"resultado": 2.0}',
              200,
            ),
          );

          final resultado =
              await service.procesarOperacion(
            10,
            5,
            'division',
          );

          expect(resultado, 2.0);
        },
      );

      test(
        'Error controlado al DIVIDIR por cero lanza Exception con mensaje de la API (400)',
        () async {

          when(
            () => mockClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).thenAnswer(
            (_) async => http.Response(
              '{"error": "No es posible dividir por cero"}',
              400,
            ),
          );

          // Verificación de excepción esperada
          expect(
            () => service.procesarOperacion(
              10,
              0,
              'division',
            ),

            throwsA(
              isA<Exception>().having(
                (e) => e.toString(),
                'descripcion',
                contains(
                  'No es posible dividir por cero',
                ),
              ),
            ),
          );
        },
      );
    },
  );
}