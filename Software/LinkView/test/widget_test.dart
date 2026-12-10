import 'package:flutter_test/flutter_test.dart';
import 'package:linkview_demo/main.dart';

void main() {
  // Testa se a aplicação inicia corretamente
  // e apresenta a tela de Login.
  testWidgets('Verifica a tela de Login do LinkView', (tester) async {
    // Inicializa a aplicação no ambiente de testes.
    await tester.pumpWidget(const LinkViewApp());

    // Verifica se o nome da plataforma está presente.
    expect(find.text('LinkView'), findsOneWidget);

    // Verifica se o título da tela de Login está presente.
    expect(find.text('Bem-vindo!'), findsOneWidget);

    // Verifica se o botão de entrada está presente.
    expect(find.text('Entrar'), findsOneWidget);
  });
}
