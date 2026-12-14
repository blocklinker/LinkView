import 'package:flutter/foundation.dart';

import '../models/device.dart';
import '../data/mock_devices.dart' as mock;

// ==========================================
// STORE - DEVICE
// ==========================================

/// Responsável pelo gerenciamento centralizado
/// dos dispositivos monitorados pelo LinkView.
///
/// Notifica a interface sempre que ocorre uma
/// alteração nos dados dos dispositivos.
class DeviceStore extends ChangeNotifier {
  // Instância única compartilhada pela aplicação.
  static final DeviceStore instance = DeviceStore._();

  /// Construtor privado para impedir a criação
  /// de múltiplas instâncias do gerenciamento.
  DeviceStore._();

  // Cria uma lista modificável a partir dos dados fictícios.
  final List<Device> _devices = List<Device>.of(mock.devices);

  /// Retorna uma lista protegida contra alterações externas.
  List<Device> get devices {
    return List.unmodifiable(_devices);
  }

  /// Retorna a quantidade total de dispositivos.
  int get totalDevices {
    return _devices.length;
  }

  /// Retorna a quantidade de dispositivos bloqueados.
  int get lockedDevices {
    return _devices.where((device) => device.locked).length;
  }

  /// Retorna a quantidade de dispositivos desbloqueados.
  int get unlockedDevices {
    return totalDevices - lockedDevices;
  }

  /// Localiza um dispositivo pela sua identificação.
  ///
  /// Retorna null caso o dispositivo não exista.
  Device? getDeviceById(String id) {
    for (final device in _devices) {
      if (device.id == id) {
        return device;
      }
    }

    return null;
  }

  /// Atualiza o estado da trava de um dispositivo.
  ///
  /// Retorna true quando a operação é bem-sucedida
  /// e false quando o dispositivo não é encontrado.
  bool updateLockStatus(String id, bool locked) {
    final int index = _devices.indexWhere((device) => device.id == id);

    // Verifica se o dispositivo existe.
    if (index == -1) {
      return false;
    }

    // Evita atualizações desnecessárias.
    if (_devices[index].locked == locked) {
      return true;
    }

    // Substitui o dispositivo pela versão atualizada.
    _devices[index] = _devices[index].copyWith(locked: locked);

    // Notifica os componentes que observam o Store.
    notifyListeners();

    return true;
  }

  /// Executa o comando simulado de bloqueio.
  bool lockDevice(String id) {
    return updateLockStatus(id, true);
  }

  /// Executa o comando simulado de desbloqueio.
  bool unlockDevice(String id) {
    return updateLockStatus(id, false);
  }
}
