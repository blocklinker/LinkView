import 'package:flutter/material.dart';

// ==========================================
// TEMA VISUAL - LINKVIEW
// ==========================================

/// Classe responsável por centralizar a identidade
/// visual e as configurações de estilo do LinkView.
class AppTheme {
  // ==========================================
  // PALETA DE CORES
  // ==========================================

  // Azul-marinho: menus e títulos principais.
  static const Color navy = Color(0xFF102F40);

  // Azul-petróleo: botões e elementos interativos.
  static const Color primary = Color(0xFF126B83);

  // Azul-claro: destaque da identidade visual.
  static const Color accent = Color(0xFF38C5D9);

  // Cor de fundo das telas.
  static const Color background = Color(0xFFF4F7F9);

  // Cor de fundo dos cartões e painéis.
  static const Color surface = Colors.white;

  // Cor das bordas e divisórias.
  static const Color border = Color(0xFFE5EAED);

  // Verde: representa dispositivos com trava fechada.
  static const Color success = Color(0xFF269B72);

  // Laranja: representa dispositivos com trava aberta.
  static const Color warning = Color(0xFFE39A38);

  // Vermelho: representa erros e situações críticas.
  static const Color error = Color(0xFFD64545);

  // ==========================================
  // CONFIGURAÇÃO DO TEMA
  // ==========================================

  /// Cria e retorna o tema principal da aplicação.
  ///
  /// Define as configurações globais de cores,
  /// tipografia, botões e campos de entrada.
  ///
  /// É chamado pelo MaterialApp durante a
  /// inicialização do LinkView.
  static ThemeData lightTheme() {
    return ThemeData(
      // Utiliza o padrão visual Material Design 3.
      useMaterial3: true,

      // Gera o esquema de cores da aplicação.
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: Brightness.light,
        primary: primary,
        surface: surface,
        error: error,
      ),

      // Define a cor de fundo padrão das telas.
      scaffoldBackgroundColor: background,

      // Define a fonte padrão da aplicação.
      fontFamily: 'Arial',

      // Configura o estilo padrão dos cabeçalhos.
      appBarTheme: const AppBarTheme(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 0,
      ),

      // Configura o estilo padrão dos botões elevados.
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),

      // Configura o estilo padrão dos campos de entrada.
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,

        // Borda padrão do campo.
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),

        // Borda quando o campo não está selecionado.
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: border),
        ),

        // Borda quando o campo está selecionado.
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
      ),

      // Configura as divisórias da aplicação.
      dividerTheme: const DividerThemeData(color: border, thickness: 1),
    );
  }
}
