import '../models/device.dart';

// ==========================================
// DADOS DEMONSTRATIVOS - LINKVIEW
// ==========================================

/// Lista de dispositivos fictícios utilizados no protótipo.
///
/// Simula os dados que futuramente serão recebidos
/// de uma API ou serviço de monitoramento.
///
/// Nesta versão, não existe comunicação com dispositivos
/// físicos ou banco de dados.

const List<Device> devices = [
  // Dispositivo 01 - Rio Grande
  Device(
    id: 'LV-001',
    location: 'Rio Grande',
    country: 'Brasil',
    latitude: -32.035,
    longitude: -52.098,
    locked: true,
  ),

  // Dispositivo 02 - Santos
  Device(
    id: 'LV-002',
    location: 'Santos',
    country: 'Brasil',
    latitude: -23.960,
    longitude: -46.333,
    locked: true,
  ),

  // Dispositivo 03 - Rotterdam
  Device(
    id: 'LV-003',
    location: 'Rotterdam',
    country: 'Holanda',
    latitude: 51.924,
    longitude: 4.477,
    locked: false,
  ),

  // Dispositivo 04 - Singapura
  Device(
    id: 'LV-004',
    location: 'Singapura',
    country: 'Singapura',
    latitude: 1.290,
    longitude: 103.852,
    locked: true,
  ),
];
