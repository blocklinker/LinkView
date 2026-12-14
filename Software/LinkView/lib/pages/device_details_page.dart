import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/device.dart';
import '../theme/app_theme.dart';
import '../stores/device_store.dart';

// ==========================================
// PAGE - DEVICE DETAILS
// ==========================================

/// Página responsável pelo monitoramento individual
/// de um dispositivo cadastrado no LinkView.
/// Página de monitoramento individual do dispositivo.
class DeviceDetailsPage extends StatefulWidget {
  final Device device;

  const DeviceDetailsPage({super.key, required this.device});

  @override
  State<DeviceDetailsPage> createState() => _DeviceDetailsPageState();
}

class _DeviceDetailsPageState extends State<DeviceDetailsPage> {
  // Gerenciamento centralizado dos dispositivos.
  final DeviceStore deviceStore = DeviceStore.instance;

  /// Consulta a versão atualizada do dispositivo.
  Device get device =>
      deviceStore.getDeviceById(widget.device.id) ?? widget.device;

  /// Registra o listener ao iniciar a página.
  @override
  void initState() {
    super.initState();

    deviceStore.addListener(onDevicesChanged);
  }

  /// Atualiza a interface após alterações no Store.
  void onDevicesChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  /// Remove o listener ao sair da página.
  @override
  void dispose() {
    deviceStore.removeListener(onDevicesChanged);

    super.dispose();
  }

  /// Constrói a estrutura principal da página.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,

      appBar: AppBar(
        backgroundColor: AppTheme.surface,
        foregroundColor: AppTheme.navy,
        title: const Text('Detalhes do dispositivo'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildHeader(),

            const SizedBox(height: 24),

            buildInformationPanel(),

            const SizedBox(height: 24),

            buildMapPanel(),

            const SizedBox(height: 24),

            buildControlPanel(),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // CABEÇALHO
  // ==========================================

  /// Apresenta a identificação do dispositivo
  /// e a descrição da página.
  Widget buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Dispositivo ${device.id}',
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.navy,
          ),
        ),

        const SizedBox(height: 8),

        const Text(
          'Monitoramento individual do dispositivo.',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ],
    );
  }

  // ==========================================
  // INFORMAÇÕES DO DISPOSITIVO
  // ==========================================

  /// Organiza os cartões de localização e status
  /// de acordo com a largura disponível na tela.
  Widget buildInformationPanel() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final locationCard = buildLocationCard();
        final statusCard = buildStatusCard();

        // Organização vertical em telas menores.
        if (constraints.maxWidth < 700) {
          return Column(
            children: [locationCard, const SizedBox(height: 16), statusCard],
          );
        }

        // Organização horizontal em telas maiores.
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: locationCard),
            const SizedBox(width: 16),
            Expanded(child: statusCard),
          ],
        );
      },
    );
  }

  /// Apresenta as informações geográficas
  /// do dispositivo selecionado.
  Widget buildLocationCard() {
    return buildPanel(
      title: 'Localização',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildInformationRow('Identificação', device.id),

          buildInformationRow('Cidade', device.location),

          buildInformationRow('País', device.country),

          buildInformationRow('Latitude', device.latitude.toStringAsFixed(5)),

          buildInformationRow('Longitude', device.longitude.toStringAsFixed(5)),
        ],
      ),
    );
  }

  /// Apresenta visualmente o estado atual da trava.
  Widget buildStatusCard() {
    final Color statusColor = device.locked
        ? AppTheme.success
        : AppTheme.warning;

    return buildPanel(
      title: 'Status da trava',

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                device.locked ? Icons.lock_outline : Icons.lock_open_outlined,
                size: 42,
                color: statusColor,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  device.locked ? 'Bloqueada' : 'Desbloqueada',

                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: statusColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Text(
            device.locked
                ? 'A trava do dispositivo está fechada.'
                : 'A trava do dispositivo está aberta.',

            style: const TextStyle(color: Colors.black54),
          ),

          const SizedBox(height: 16),

          buildInformationRow('Fonte dos dados', 'Simulação local'),
        ],
      ),
    );
  }

  /// Constrói uma linha de informação contendo
  /// o nome do atributo e seu respectivo valor.
  Widget buildInformationRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.black54)),
          ),

          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppTheme.navy,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // MAPA INDIVIDUAL
  // ==========================================

  /// Constrói o mapa interativo centralizado
  /// na localização do dispositivo selecionado.
  Widget buildMapPanel() {
    final LatLng position = LatLng(device.latitude, device.longitude);

    return buildPanel(
      title: 'Localização geográfica',

      child: SizedBox(
        height: 420,

        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),

          child: FlutterMap(
            options: MapOptions(
              initialCenter: position,
              initialZoom: 12,
              minZoom: 2,
              maxZoom: 18,
            ),

            children: [
              // Carrega o mapa do OpenStreetMap.
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',

                userAgentPackageName: 'com.linkview.demo',
              ),

              // Exibe o marcador do dispositivo.
              MarkerLayer(
                markers: [
                  Marker(
                    point: position,
                    width: 60,
                    height: 60,

                    child: const Icon(
                      Icons.location_on_rounded,
                      color: AppTheme.primary,
                      size: 50,
                    ),
                  ),
                ],
              ),

              // Apresenta os créditos do provedor.
              const SimpleAttributionWidget(
                source: Text('© OpenStreetMap contributors'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ==========================================
  // CONTROLE DA TRAVA
  // ==========================================

  /// Solicita a confirmação do usuário antes de
  /// executar um comando de bloqueio ou desbloqueio.
  Future<void> confirmLockStatus(bool locked) async {
    final String action = locked ? 'bloquear' : 'desbloquear';

    final String deviceId = device.id;

    // Abre a janela de confirmação.
    final bool? confirmed = await showDialog<bool>(
      context: context,

      // Impede o fechamento ao clicar fora da janela.
      barrierDismissible: false,

      builder: (dialogContext) {
        return AlertDialog(
          icon: const Icon(
            Icons.warning_amber_rounded,
            color: AppTheme.warning,
            size: 40,
          ),

          title: Text(locked ? 'Confirmar bloqueio' : 'Confirmar desbloqueio'),

          content: Text(
            'Deseja realmente $action '
            'o dispositivo $deviceId?\n\n'
            'Esta operação será executada '
            'em modo de simulação.',
          ),

          actions: [
            // Cancela a operação.
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },

              child: const Text('Cancelar'),
            ),

            // Confirma a operação.
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },

              child: const Text('Confirmar'),
            ),
          ],
        );
      },
    );

    // Verifica se a página continua ativa.
    if (!mounted) {
      return;
    }

    // Executa o comando somente após a confirmação.
    if (confirmed == true) {
      changeLockStatus(locked);
    }
  }

  /// Executa o comando simulado de alteração da trava.
  void changeLockStatus(bool locked) {
    final bool success = deviceStore.updateLockStatus(device.id, locked);

    // Apresenta o resultado da operação.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: success ? AppTheme.success : AppTheme.error,

        content: Text(
          success
              ? locked
                    ? 'Dispositivo bloqueado com sucesso.'
                    : 'Dispositivo desbloqueado com sucesso.'
              : 'Não foi possível executar o comando.',
        ),
      ),
    );
  }

  /// Constrói o painel de controle da trava.
  ///
  /// Habilita somente os comandos compatíveis
  /// com o estado atual do dispositivo.
  Widget buildControlPanel() {
    return buildPanel(
      title: 'Controle do dispositivo',

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gerencie o estado da trava do dispositivo.',
            style: TextStyle(color: Colors.black54),
          ),

          const SizedBox(height: 20),

          Wrap(
            spacing: 12,
            runSpacing: 12,

            children: [
              // Habilitado quando a trava está aberta.
              ElevatedButton.icon(
                onPressed: device.locked ? null : () => confirmLockStatus(true),

                icon: const Icon(Icons.lock_outline),

                label: const Text('Bloquear'),
              ),

              // Habilitado quando a trava está fechada.
              OutlinedButton.icon(
                onPressed: device.locked
                    ? () => confirmLockStatus(false)
                    : null,

                icon: const Icon(Icons.lock_open_outlined),

                label: const Text('Desbloquear'),
              ),
            ],
          ),

          const SizedBox(height: 16),

          const Text(
            'Modo de operação: simulação local.',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // ==========================================
  // COMPONENTE VISUAL PADRÃO
  // ==========================================

  /// Constrói um painel reutilizável para manter
  /// a padronização visual da página.
  Widget buildPanel({required String title, required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppTheme.navy,
            ),
          ),

          const SizedBox(height: 20),

          child,
        ],
      ),
    );
  }
}
