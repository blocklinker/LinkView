import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Componente responsável por apresentar um indicador
/// resumido no Dashboard do LinkView.
///
/// Pode ser reutilizado em diferentes telas da aplicação.
class SummaryCard extends StatelessWidget {
  // Título do indicador.
  final String title;

  // Valor apresentado no cartão.
  final String value;

  // Ícone representativo do indicador.
  final IconData icon;

  // Cor utilizada para destacar o indicador.
  final Color color;

  /// Construtor do cartão de indicadores.
  const SummaryCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  /// Constrói a interface visual do cartão.
  ///
  /// Organiza o ícone, o título e o valor recebido
  /// através dos parâmetros do componente.
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),

      child: Row(
        children: [
          // Ícone representativo do indicador.
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 26),
          ),

          const SizedBox(width: 16),

          // Informações do indicador.
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),

                const SizedBox(height: 6),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.navy,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
