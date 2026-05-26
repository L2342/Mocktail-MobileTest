import 'package:flutter_test/flutter_test.dart';

import 'package:frontend_calculadora/main.dart';

void main() {
  testWidgets('Calculadora renderiza elementos principales', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Calculadora Distribuida'), findsOneWidget);
    expect(find.text('Primer Número'), findsOneWidget);
    expect(find.text('Segundo Número'), findsOneWidget);
    expect(find.text('Resultado: -'), findsOneWidget);

    expect(find.text('+'), findsOneWidget);
    expect(find.text('-'), findsOneWidget);
    expect(find.text('*'), findsOneWidget);
    expect(find.text('/'), findsOneWidget);
  });
}
