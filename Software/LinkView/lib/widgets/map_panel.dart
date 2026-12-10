import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/device.dart';
import '../theme/app_theme.dart';

/// Componente responsável pela visualização geográfica
/// dos dispositivos monitorados pelo LinkView.
class MapPanel extends StatelessWidget {
  // Controlador responsável pela movimentação do mapa.
  final MapController mapController;

  // Lista de dispositivos monitorados.
  final List<Device> devices;

  // Índice do dispositivo atualmente selecionado.
  final int selectedIndex;

  // Função executada ao selecionar um marcador.
  final ValueChanged<int> onDeviceSelected;

  /// Construtor do componente de monitoramento geográfico.
  const MapPanel({
    super.key,
    required this.mapController,
    required this.devices,
    required this.selectedIndex,
    required this.onDeviceSelected,
  });

  /// Constrói a estrutura visual do painel do mapa.
  ///
  /// Organiza o cabeçalho, o mapa interativo,
  /// os marcadores e os créditos do provedor.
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
          const Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mapa de monitoramento',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppTheme.navy,
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  'Localização dos dispositivos monitorados.',
                  style: TextStyle(color: Colors.black54, fontSize: 13),
                ),
              ],
            ),
          ),

          // Área destinada ao mapa interativo.
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(12),
              ),

              child: FlutterMap(
                mapController: mapController,

                options: const MapOptions(
                  initialCenter: LatLng(0, 0),
                  initialZoom: 2,
                  minZoom: 2,
                  maxZoom: 18,
                ),

                children: [
                  // Carrega as imagens do OpenStreetMap.
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.linkview.demo',
                  ),

                  // Exibe os marcadores dos dispositivos.
                  MarkerLayer(markers: buildMarkers()),

                  // Apresenta os créditos do provedor.
                  const RichAttribution(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Gera os marcadores a partir da lista de dispositivos.
  ///
  /// Cada marcador representa a localização geográfica
  /// de um dispositivo e permite sua seleção.
  List<Marker> buildMarkers() {
    return List.generate(devices.length, (index) {
      final device = devices[index];

      final bool selected = index == selectedIndex;

      return Marker(
        point: LatLng(device.latitude, device.longitude),

        width: 50,
        height: 50,

        child: GestureDetector(
          // Notifica o Dashboard sobre a seleção.
          onTap: () => onDeviceSelected(index),

          child: Icon(
            Icons.location_on_rounded,

            color: selected ? AppTheme.accent : AppTheme.primary,

            size: selected ? 48 : 36,
          ),
        ),
      );
    });
  }
}

/// Componente responsável por apresentar os créditos
/// do provedor de mapas OpenStreetMap.
class RichAttribution extends StatelessWidget {
  /// Construtor do componente de atribuição.
  const RichAttribution({super.key});

  /// Constrói a identificação do provedor de mapas.
  @override
  Widget build(BuildContext context) {
    return const SimpleAttributionWidget(
      source: Text('© OpenStreetMap contributors'),
    );
  }
}
