// Teste básico do aplicativo EcoHábitos.
// Verifica se o app abre corretamente e exibe a tela principal.

import 'package:flutter_test/flutter_test.dart';
import 'package:eco_habitos/main.dart';

void main() {
  testWidgets('App abre e exibe tela principal', (WidgetTester tester) async {
    await tester.pumpWidget(const EcoHabitosApp());
    await tester.pumpAndSettle();

    // Verifica se o título do app aparece na AppBar
    expect(find.text('EcoHábitos'), findsOneWidget);
  });
}
