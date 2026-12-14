import 'package:flutter/material.dart';

import '../models/device.dart';
import '../theme/app_theme.dart';
import '../widgets/summary_card.dart';
import 'device_details_page.dart';
import '../stores/device_store.dart';

/// Página responsável pelo gerenciamento dos
/// dispositivos cadastrados no LinkView.
class DevicesPage extends StatefulWidget {
  /// Construtor da página de dispositivos.
  const DevicesPage({super.key});

  /// Cria o estado responsável pelo gerenciamento
  /// da pesquisa e dos filtros da página.
  @override
  State<DevicesPage> createState() => _DevicesPageState();
}

class _DevicesPageState extends State<DevicesPage> {
  // Instância compartilhada do gerenciamento de dispositivos.
  final DeviceStore deviceStore = DeviceStore.instance;

  /// Retorna a lista atualizada dos dispositivos.
  List<Device> get devices => deviceStore.devices;

  // Controlador do campo de pesquisa.
  final TextEditingController searchController = TextEditingController();

  // Armazena o texto informado na pesquisa.
  String searchQuery = '';

  /// Retorna os dispositivos que correspondem à pesquisa.
  ///
  /// A pesquisa considera a identificação, localização
  /// e país, ignorando diferenças entre letras
  /// maiúsculas e minúsculas.
  List<Device> get filteredDevices {
    final String query = searchQuery.trim().toLowerCase();

    return devices.where((device) {
      final bool matchesId = device.id.toLowerCase().contains(query);

      final bool matchesLocation = device.location.toLowerCase().contains(
        query,
      );

      final bool matchesCountry = device.country.toLowerCase().contains(query);

      return matchesId || matchesLocation || matchesCountry;
    }).toList();
  }

  /// Inicializa a página e registra o listener
  /// responsável por acompanhar alterações nos dispositivos.
  @override
  void initState() {
    super.initState();

    deviceStore.addListener(onDevicesChanged);
  }

  /// Atualiza a interface quando os dados
  /// dos dispositivos são modificados.
  void onDevicesChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  /// Constrói a estrutura principal da página.
  ///
  /// Organiza o cabeçalho, os indicadores
  /// e a tabela de dispositivos cadastrados.
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.background,

      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            buildHeader(),

            const SizedBox(height: 24),

            buildIndicators(),

            const SizedBox(height: 24),

            buildDeviceTable(context),
          ],
        ),
      ),
    );
  }

  /// Constrói o cabeçalho da página.
  Widget buildHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          'Dispositivos',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.navy,
          ),
        ),

        SizedBox(height: 8),

        Text(
          'Gerencie os dispositivos vinculados à sua conta.',
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
      ],
    );
  }

  /// Calcula e apresenta os indicadores dos dispositivos.
  ///
  /// Contabiliza o total de dispositivos cadastrados,
  /// bloqueados e desbloqueados.
  Widget buildIndicators() {
    // Consulta os indicadores no gerenciamento centralizado.
    final int total = deviceStore.totalDevices;

    final int locked = deviceStore.lockedDevices;

    final int unlocked = deviceStore.unlockedDevices;

    return LayoutBuilder(
      builder: (context, constraints) {
        final double cardWidth = constraints.maxWidth >= 750
            ? (constraints.maxWidth - 32) / 3
            : constraints.maxWidth;

        return Wrap(
          spacing: 16,
          runSpacing: 16,

          children: [
            SizedBox(
              width: cardWidth,
              child: SummaryCard(
                title: 'Total de dispositivos',
                value: total.toString(),
                icon: Icons.inventory_2_outlined,
                color: AppTheme.primary,
              ),
            ),

            SizedBox(
              width: cardWidth,
              child: SummaryCard(
                title: 'Bloqueados',
                value: locked.toString(),
                icon: Icons.lock_outline,
                color: AppTheme.success,
              ),
            ),

            SizedBox(
              width: cardWidth,
              child: SummaryCard(
                title: 'Desbloqueados',
                value: unlocked.toString(),
                icon: Icons.lock_open_outlined,
                color: AppTheme.warning,
              ),
            ),
          ],
        );
      },
    );
  }

  /// Remove o listener e libera os recursos
  /// utilizados pela página de dispositivos.
  @override
  void dispose() {
    deviceStore.removeListener(onDevicesChanged);

    searchController.dispose();

    super.dispose();
  }

  Widget buildDeviceTable(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Padding(
            padding: EdgeInsets.all(20),

            child: Text(
              'Dispositivos cadastrados',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppTheme.navy,
              ),
            ),
          ),

          buildSearchBar(),

          const Divider(height: 1),

          // Permite rolagem horizontal em telas menores.
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: ConstrainedBox(
                  constraints: BoxConstraints(minWidth: constraints.maxWidth),

                  child: DataTable(
                    columnSpacing: 24,
                    headingRowHeight: 55,
                    dataRowMinHeight: 65,
                    dataRowMaxHeight: 65,

                    columns: const [
                      DataColumn(label: Text('Identificação')),
                      DataColumn(label: Text('Ações')),
                      DataColumn(label: Text('Cidade')),
                      DataColumn(label: Text('País')),
                      DataColumn(label: Text('Latitude')),
                      DataColumn(label: Text('Longitude')),
                      DataColumn(label: Text('Status da trava')),
                    ],

                    // Gera as linhas utilizando os dispositivos filtrados.
                    rows: filteredDevices.map((device) {
                      return buildDeviceRow(context, device);
                    }).toList(),
                  ),
                ),
              );
            },
          ),

          const Divider(height: 1),

          Padding(
            padding: const EdgeInsets.all(20),

            child: Text(
              'Exibindo ${filteredDevices.length} de '
              '${devices.length} dispositivos',

              style: const TextStyle(color: Colors.black54, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  /// Constrói uma linha da tabela de dispositivos.
  ///
  /// Apresenta a identificação, botão de detalhes,
  /// localização geográfica e status da trava.
  DataRow buildDeviceRow(BuildContext context, Device device) {
    return DataRow(
      cells: [
        // Identificação do dispositivo.
        DataCell(
          Text(
            device.id,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: AppTheme.navy,
            ),
          ),
        ),

        // Botão de acesso ao monitoramento individual.
        DataCell(
          OutlinedButton.icon(
            onPressed: () {
              showDeviceDetails(context, device);
            },

            icon: const Icon(Icons.visibility_outlined, size: 18),

            label: const Text('Detalhes'),
          ),
        ),

        // Informações geográficas.
        DataCell(Text(device.location)),

        DataCell(Text(device.country)),

        DataCell(Text(device.latitude.toStringAsFixed(3))),

        DataCell(Text(device.longitude.toStringAsFixed(3))),

        // Estado atual da trava.
        DataCell(buildLockStatus(device.locked)),
      ],
    );
  }

  /// Constrói o campo de pesquisa de dispositivos.
  ///
  /// Atualiza a tabela automaticamente sempre que
  /// o usuário modifica o texto informado.
  Widget buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(20),

      child: TextField(
        controller: searchController,

        decoration: InputDecoration(
          hintText: 'Pesquisar dispositivo...',

          prefixIcon: const Icon(Icons.search, color: AppTheme.primary),

          suffixIcon: searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear),

                  // Limpa o campo e restaura a listagem.
                  onPressed: () {
                    searchController.clear();

                    setState(() {
                      searchQuery = '';
                    });
                  },
                )
              : null,

          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),

        // Atualiza a pesquisa a cada alteração.
        onChanged: (value) {
          setState(() {
            searchQuery = value;
          });
        },
      ),
    );
  }

  /// Constrói o indicador visual do status da trava.
  ///
  /// Utiliza verde para dispositivos bloqueados
  /// e laranja para dispositivos desbloqueados.
  Widget buildLockStatus(bool locked) {
    final Color color = locked ? AppTheme.success : AppTheme.warning;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(8),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(
            locked ? Icons.lock_outline : Icons.lock_open_outlined,

            color: color,
            size: 16,
          ),

          const SizedBox(width: 6),

          Text(
            locked ? 'Bloqueada' : 'Desbloqueada',

            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Abre a página de monitoramento individual
  /// do dispositivo selecionado pelo usuário.
  void showDeviceDetails(BuildContext context, Device device) {
    Navigator.push(
      context,

      MaterialPageRoute(
        builder: (context) => DeviceDetailsPage(device: device),
      ),
    );
  }
}
