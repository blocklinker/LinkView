import 'package:flutter/material.dart';

import '../models/device.dart';
import '../theme/app_theme.dart';

/// Componente responsável por apresentar a lista
/// de dispositivos monitorados pelo LinkView.
class DevicePanel extends StatelessWidget {
  // Lista de dispositivos disponíveis.
  final List<Device> devices;

  // Índice do dispositivo atualmente selecionado.
  final int selectedIndex;

  // Função executada ao selecionar um dispositivo.
  final ValueChanged<int> onDeviceSelected;

  /// Construtor do painel de dispositivos.
  const DevicePanel({
    super.key,
    required this.devices,
    required this.selectedIndex,
    required this.onDeviceSelected,
  });

  /// Constrói a interface principal do painel.
  ///
  /// Organiza o cabeçalho e a lista de dispositivos.
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cabeçalho do painel.
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dispositivos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.navy,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  '${devices.length} dispositivos cadastrados',
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ],
            ),
          ),

          const Divider(height: 1),

          // Lista de dispositivos.
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(12),

              itemCount: devices.length,

              separatorBuilder: (_, _) => const SizedBox(height: 10),

              itemBuilder: (context, index) {
                return buildDeviceItem(index);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Constrói um item individual da lista.
  ///
  /// Recebe o índice do dispositivo, verifica se está
  /// selecionado e apresenta suas informações.
  Widget buildDeviceItem(int index) {
    final device = devices[index];

    final bool selected = index == selectedIndex;

    return Material(
      color: selected
          ? AppTheme.primary.withValues(alpha: 0.08)
          : AppTheme.surface,

      borderRadius: BorderRadius.circular(10),

      child: InkWell(
        borderRadius: BorderRadius.circular(10),

        // Notifica o Dashboard sobre a seleção.
        onTap: () => onDeviceSelected(index),

        child: Container(
          padding: const EdgeInsets.all(14),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: selected ? AppTheme.primary : AppTheme.border,
            ),
          ),

          child: Row(
            children: [
              // Ícone representativo do dispositivo.
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppTheme.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(8),
                ),

                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: AppTheme.primary,
                ),
              ),

              const SizedBox(width: 12),

              // Informações do dispositivo.
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      device.id,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppTheme.navy,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${device.latitude.toStringAsFixed(3)}, '
                      '${device.longitude.toStringAsFixed(3)}',

                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // Indicador de seleção.
              Icon(
                selected ? Icons.check_circle : Icons.chevron_right,

                color: selected ? AppTheme.primary : Colors.black38,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
