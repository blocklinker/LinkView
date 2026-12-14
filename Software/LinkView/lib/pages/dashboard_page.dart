import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../models/device.dart';

import 'login_page.dart';
import 'devices_page.dart';

import '../widgets/summary_card.dart';
import '../widgets/sidebar.dart';
import '../widgets/map_panel.dart';
import '../widgets/device_panel.dart';
import '../stores/device_store.dart';

/// Representa a tela principal de monitoramento do LinkView.
///
/// Utiliza um StatefulWidget para permitir atualizações
/// na seleção dos dispositivos e na interação com o mapa.
///
class DashboardPage extends StatefulWidget {
  /// Construtor da tela Dashboard.
  ///
  const DashboardPage({super.key});

  /// Cria o estado responsável pelo gerenciamento do Dashboard.
  ///
  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  // Instância compartilhada do gerenciamento de dispositivos.
  final DeviceStore deviceStore = DeviceStore.instance;

  /// Retorna a lista atualizada dos dispositivos
  /// armazenados no gerenciamento centralizado.
  List<Device> get devices => deviceStore.devices;

  // Armazena a página atualmente selecionada no menu.
  String activePage = 'Dashboard';

  final MapController mapController = MapController();

  Device get selectedDevice => devices[selectedIndex];

  /// Remove o listener e libera os recursos
  /// utilizados pelo Dashboard ao encerrar a página.
  @override
  void dispose() {
    deviceStore.removeListener(onDevicesChanged);

    mapController.dispose();

    super.dispose();
  }

  /// Inicializa o Dashboard e registra o listener
  /// responsável por acompanhar as alterações
  /// realizadas no DeviceStore.
  @override
  void initState() {
    super.initState();

    deviceStore.addListener(onDevicesChanged);
  }

  /// Atualiza a interface sempre que os dados
  /// dos dispositivos forem modificados no Store.
  void onDevicesChanged() {
    if (!mounted) {
      return;
    }

    setState(() {});
  }

  /// Retorna o conteúdo correspondente à página
  /// selecionada no menu lateral.
  ///
  /// As funcionalidades ainda não implementadas
  /// apresentam uma mensagem temporária.
  /// Retorna o conteúdo da página selecionada no menu.
  Widget pageContent(bool wide) {
    switch (activePage) {
      case 'Dashboard':
        return dashboardContent(wide);

      case 'Dispositivos':
        return const DevicesPage();

      default:
        return Center(
          child: Text(
            '$activePage - Em desenvolvimento',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
          ),
        );
    }
  }

  /// Atualiza a página selecionada pelo usuário.
  ///
  /// Utiliza setState() para atualizar a interface
  /// e destacar a opção selecionada no menu lateral.
  void navigateTo(String page) {
    setState(() {
      activePage = page;
    });
  }

  void selectDevice(int index) {
    setState(() {
      selectedIndex = index;
    });

    mapController.move(
      LatLng(devices[index].latitude, devices[index].longitude),
      5,
    );
  }

  void logout() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  /// Constrói a estrutura principal da plataforma.
  ///
  /// Organiza a barra superior, o menu de navegação
  /// e o conteúdo da página selecionada.
  @override
  Widget build(BuildContext context) {
    final bool showSidebar = MediaQuery.sizeOf(context).width >= 1000;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF102F40),
        foregroundColor: Colors.white,

        title: const Row(
          children: [
            Icon(Icons.location_on_rounded, color: Color(0xFF38C5D9)),

            SizedBox(width: 10),

            Text('LinkView', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),

        actions: [
          const Center(child: Text('Cliente')),

          const SizedBox(width: 18),

          IconButton(
            tooltip: 'Sair',
            onPressed: logout,
            icon: const Icon(Icons.logout),
          ),

          const SizedBox(width: 10),
        ],
      ),

      // Menu lateral recolhível para telas menores.
      drawer: showSidebar
          ? null
          : Drawer(
              child: Sidebar(
                activePage: activePage,

                onNavigate: (page) {
                  Navigator.pop(context);
                  navigateTo(page);
                },

                onLogout: () {
                  Navigator.pop(context);
                  logout();
                },
              ),
            ),

      // Estrutura principal da plataforma.
      body: Row(
        children: [
          // Exibe o menu lateral em computadores.
          if (showSidebar) sidebar(),

          // Exibe o conteúdo da página selecionada.
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final bool wide = constraints.maxWidth >= 850;

                return pageContent(wide);
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Organiza o conteúdo do Dashboard conforme
  /// a largura disponível na tela.
  Widget dashboardContent(bool wide) {
    // Layout para computadores.
    if (wide) {
      return Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            dashboardTitle(),

            const SizedBox(height: 20),

            summaryCards(),

            const SizedBox(height: 20),

            Expanded(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(flex: 7, child: mapPanel()),

                  const SizedBox(width: 20),

                  Expanded(flex: 3, child: devicePanel()),
                ],
              ),
            ),
          ],
        ),
      );
    }

    // Layout para telas menores.
    return SingleChildScrollView(
      padding: const EdgeInsets.all(14),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          dashboardTitle(),

          const SizedBox(height: 16),

          summaryCards(),

          const SizedBox(height: 16),

          SizedBox(height: 400, child: mapPanel()),

          const SizedBox(height: 16),

          SizedBox(height: 400, child: devicePanel()),
        ],
      ),
    );
  }

  Widget dashboardTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Painel de monitoramento',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color(0xFF183849),
          ),
        ),
        SizedBox(height: 5),
        Text(
          'Acompanhe seus dispositivos e suas localizações.',
          style: TextStyle(color: Colors.black54),
        ),
      ],
    );
  }

  Widget summaryCards() {
    // Consulta os indicadores diretamente no DeviceStore.
    final int lockedCount = deviceStore.lockedDevices;

    final int unlockedCount = deviceStore.unlockedDevices;

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 500;

        return GridView.count(
          crossAxisCount: compact ? 2 : 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: compact ? 2.2 : 2.8,
          children: [
            summaryCard(
              'Dispositivos',
              '${deviceStore.totalDevices}',
              Icons.inventory_2_outlined,
              const Color(0xFF126B83),
            ),
            summaryCard(
              'Travas fechadas',
              '$lockedCount',
              Icons.lock_outline,
              Colors.green,
            ),
            summaryCard(
              'Travas abertas',
              '$unlockedCount',
              Icons.lock_open_outlined,
              Colors.orange,
            ),
          ],
        );
      },
    );
  }

  /// Cria um cartão de indicador utilizando
  /// o componente reutilizável SummaryCard.
  Widget summaryCard(String title, String value, IconData icon, Color color) {
    return SummaryCard(title: title, value: value, icon: icon, color: color);
  }

  /// Carrega o menu lateral e encaminha
  /// as ações de navegação e encerramento da sessão.
  Widget sidebar() {
    return Sidebar(
      activePage: activePage,
      onNavigate: navigateTo,
      onLogout: logout,
    );
  }

  /// Carrega o componente de monitoramento geográfico.
  ///
  /// Compartilha os dispositivos, o controlador do mapa
  /// e a função responsável pela seleção.
  Widget mapPanel() {
    return MapPanel(
      mapController: mapController,
      devices: devices,
      selectedIndex: selectedIndex,
      onDeviceSelected: selectDevice,
    );
  }

  /// Carrega o painel de dispositivos monitorados.
  ///
  /// Compartilha a lista de dispositivos e a função
  /// responsável por atualizar a seleção no Dashboard.
  Widget devicePanel() {
    return DevicePanel(
      devices: devices,
      selectedIndex: selectedIndex,
      onDeviceSelected: selectDevice,
    );
  }
}
