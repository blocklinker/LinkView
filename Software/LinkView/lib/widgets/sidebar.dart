import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Componente responsável pelo menu lateral do LinkView.
///
/// Centraliza as opções de navegação e encerramento
/// da sessão do usuário.
class Sidebar extends StatelessWidget {
  // Identifica a opção atualmente selecionada.
  final String activePage;

  // Função executada ao selecionar uma opção do menu.
  final ValueChanged<String> onNavigate;

  // Função executada ao encerrar a sessão.
  final VoidCallback onLogout;

  /// Construtor do menu lateral.
  const Sidebar({
    super.key,
    required this.activePage,
    required this.onNavigate,
    required this.onLogout,
  });

  /// Constrói a estrutura visual do menu lateral.
  ///
  /// Organiza a identidade visual, as opções de navegação
  /// e o botão de encerramento da sessão.
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      color: AppTheme.navy,
      padding: const EdgeInsets.all(20),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Identidade visual do LinkView.
          const Row(
            children: [
              Icon(Icons.location_on_rounded, color: AppTheme.accent, size: 32),
              SizedBox(width: 10),
              Text(
                'LinkView',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          const Text(
            'Portal de Monitoramento',
            style: TextStyle(color: Colors.white54, fontSize: 12),
          ),

          const SizedBox(height: 40),

          // Opções de navegação.
          sidebarItem(Icons.dashboard_outlined, 'Dashboard'),

          sidebarItem(Icons.inventory_2_outlined, 'Dispositivos'),

          sidebarItem(Icons.map_outlined, 'Monitoramento'),

          sidebarItem(Icons.history, 'Histórico'),

          sidebarItem(Icons.settings_outlined, 'Configurações'),

          const Spacer(),

          const Divider(color: Colors.white24),

          // Botão responsável por encerrar a sessão.
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.white70),
            title: const Text('Sair', style: TextStyle(color: Colors.white70)),
            onTap: onLogout,
          ),
        ],
      ),
    );
  }

  /// Constrói uma opção individual do menu lateral.
  ///
  /// Recebe o ícone e o nome da página.
  /// Destaca visualmente a opção atualmente selecionada.
  Widget sidebarItem(IconData icon, String label) {
    final bool active = activePage == label;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),

      child: Material(
        color: active ? AppTheme.primary : Colors.transparent,

        borderRadius: BorderRadius.circular(8),

        child: ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),

          leading: Icon(icon, color: active ? Colors.white : Colors.white70),

          title: Text(
            label,
            style: TextStyle(
              color: active ? Colors.white : Colors.white70,

              fontWeight: active ? FontWeight.bold : FontWeight.normal,
            ),
          ),

          // Executa a função de navegação recebida.
          onTap: () => onNavigate(label),
        ),
      ),
    );
  }
}
