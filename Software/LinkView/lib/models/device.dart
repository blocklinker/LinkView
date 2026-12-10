
// ==========================================
// MODEL - DEVICE
// ==========================================

/// Representa um dispositivo monitorado pelo LinkView.
///
/// Esta classe armazena as informações de identificação,
/// localização geográfica e estado da trava.
class Device {
  final String id;
  final String location;
  final String country;
  final double latitude;
  final double longitude;
  final bool locked;

  /// Construtor responsável por inicializar um dispositivo.
  ///
  /// Todos os parâmetros são obrigatórios:
  /// id: identificador único do dispositivo.
  /// location: cidade onde está localizado.
  /// country: país onde está localizado.
  /// latitude: coordenada geográfica de latitude.
  /// longitude: coordenada geográfica de longitude.
  /// locked: true para trava fechada e false para aberta.
  const Device({
    required this.id,
    required this.location,
    required this.country,
    required this.latitude,
    required this.longitude,
    required this.locked,
  });
}
