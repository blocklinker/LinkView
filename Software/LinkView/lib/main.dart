import 'package:flutter/material.dart';

import 'pages/login_page.dart';
import 'theme/app_theme.dart';

// ==========================================
// INICIALIZAÇÃO DA APLICAÇÃO - LINKVIEW
// ==========================================

/// Ponto de entrada da aplicação.
///
/// Este método é executado quando o Flutter inicia.
/// runApp() carrega o componente principal do LinkView.
void main() {
  runApp(const LinkViewApp());
}

/// Classe principal da aplicação LinkView.
///
/// Responsável por configurar as propriedades globais,
/// carregar o tema visual e definir a tela inicial.
class LinkViewApp extends StatelessWidget {
  /// Construtor da aplicação principal.
  const LinkViewApp({super.key});

  /// Constrói a estrutura principal da aplicação.
  ///
  /// Parâmetro:
  /// context: contexto do componente na árvore do Flutter.
  ///
  /// Retorno:
  /// Widget contendo as configurações globais da aplicação.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Remove a indicação de ambiente DEBUG.
      debugShowCheckedModeBanner: false,

      // Define o título da aplicação.
      title: 'LinkView',

      // Carrega o tema visual centralizado.
      theme: AppTheme.lightTheme(),

      // Define o Login como tela inicial.
      home: const LoginPage(),
    );
  }
}
