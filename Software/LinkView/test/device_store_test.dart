import 'package:flutter_test/flutter_test.dart';
import 'package:linkview_demo/stores/device_store.dart';

void main() {
  final DeviceStore store = DeviceStore.instance;

  // Restaura os estados originais antes de cada teste.
  setUp(() {
    store.lockDevice('LV-001');
    store.lockDevice('LV-002');
    store.unlockDevice('LV-003');
    store.lockDevice('LV-004');
  });

  group('Testes do DeviceStore', () {
    // Verifica a quantidade inicial de dispositivos.
    test('Deve possuir quatro dispositivos', () {
      expect(store.totalDevices, 4);
    });

    // Verifica os indicadores iniciais.
    test('Deve possuir três travas bloqueadas', () {
      expect(store.lockedDevices, 3);
      expect(store.unlockedDevices, 1);
    });

    // Verifica a busca de dispositivos.
    test('Deve localizar um dispositivo pelo ID', () {
      final device = store.getDeviceById('LV-001');

      expect(device, isNotNull);
      expect(device?.id, 'LV-001');
    });

    // Verifica o comando de desbloqueio.
    test('Deve desbloquear um dispositivo', () {
      final result = store.unlockDevice('LV-001');

      expect(result, isTrue);
      expect(store.getDeviceById('LV-001')?.locked, isFalse);
    });

    // Verifica o comando de bloqueio.
    test('Deve bloquear um dispositivo', () {
      final result = store.lockDevice('LV-003');

      expect(result, isTrue);
      expect(store.getDeviceById('LV-003')?.locked, isTrue);
    });

    // Verifica a atualização dos indicadores.
    test('Deve atualizar os indicadores', () {
      store.unlockDevice('LV-001');

      expect(store.lockedDevices, 2);
      expect(store.unlockedDevices, 2);
      expect(store.totalDevices, 4);
    });

    // Verifica o tratamento de IDs inexistentes.
    test('Deve rejeitar dispositivo inexistente', () {
      final result = store.lockDevice('LV-999');

      expect(result, isFalse);
      expect(store.getDeviceById('LV-999'), isNull);
    });

    // Verifica a notificação dos componentes.
    test('Deve notificar os listeners', () {
      int notifications = 0;

      void listener() {
        notifications++;
      }

      store.addListener(listener);

      addTearDown(() {
        store.removeListener(listener);
      });

      store.unlockDevice('LV-001');

      expect(notifications, 1);
    });

    // Evita notificações quando o estado não muda.
    test('Não deve notificar sem alteração', () {
      int notifications = 0;

      void listener() {
        notifications++;
      }

      store.addListener(listener);

      addTearDown(() {
        store.removeListener(listener);
      });

      store.lockDevice('LV-001');

      expect(notifications, 0);
    });

    // Verifica a proteção da lista de dispositivos.
    test('Não deve permitir alteração externa da lista', () {
      expect(() => store.devices.clear(), throwsUnsupportedError);
    });
  });
}
