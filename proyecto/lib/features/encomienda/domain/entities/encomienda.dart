import 'package:equatable/equatable.dart';

enum EncomiendaEstado {
  registrado,
  enTransito,
  enReparto,
  entregado,
  noEntregado,
  devuelto,
}

enum TipoCarga {
  normal,
  fragil,
  perecedera,
  peligrosa,
}

class Encomienda extends Equatable {
  final String id;
  final String codigoSeguimiento;
  final String remitenteNombre;
  final String remitenteTelefono;
  final String remitenteDireccion;
  final String destinatarioNombre;
  final String destinatarioTelefono;
  final String destinatarioDireccion;
  final double peso;
  final double volumen;
  final String destino;
  final TipoCarga tipoCarga;
  final double tarifa;
  final EncomiendaEstado estado;
  final String? vehiculoId;
  final String? repartidorId;
  final DateTime fechaRegistro;
  final DateTime? fechaEntrega;
  final String? observaciones;
  final String? qrCode;
  final String? firmaDigital;
  final String? fotoEvidencia;
  final double? latitudEntrega;
  final double? longitudEntrega;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Encomienda({
    required this.id,
    required this.codigoSeguimiento,
    required this.remitenteNombre,
    required this.remitenteTelefono,
    required this.remitenteDireccion,
    required this.destinatarioNombre,
    required this.destinatarioTelefono,
    required this.destinatarioDireccion,
    required this.peso,
    required this.volumen,
    required this.destino,
    required this.tipoCarga,
    required this.tarifa,
    required this.estado,
    this.vehiculoId,
    this.repartidorId,
    required this.fechaRegistro,
    this.fechaEntrega,
    this.observaciones,
    this.qrCode,
    this.firmaDigital,
    this.fotoEvidencia,
    this.latitudEntrega,
    this.longitudEntrega,
    this.createdAt,
    this.updatedAt,
  });

  @override
  List<Object?> get props => [
        id,
        codigoSeguimiento,
        remitenteNombre,
        remitenteTelefono,
        remitenteDireccion,
        destinatarioNombre,
        destinatarioTelefono,
        destinatarioDireccion,
        peso,
        volumen,
        destino,
        tipoCarga,
        tarifa,
        estado,
        vehiculoId,
        repartidorId,
        fechaRegistro,
        fechaEntrega,
        observaciones,
        qrCode,
        firmaDigital,
        fotoEvidencia,
        latitudEntrega,
        longitudEntrega,
        createdAt,
        updatedAt,
      ];

  String get estadoDisplayName {
    switch (estado) {
      case EncomiendaEstado.registrado:
        return 'Registrado';
      case EncomiendaEstado.enTransito:
        return 'En Tránsito';
      case EncomiendaEstado.enReparto:
        return 'En Reparto';
      case EncomiendaEstado.entregado:
        return 'Entregado';
      case EncomiendaEstado.noEntregado:
        return 'No Entregado';
      case EncomiendaEstado.devuelto:
        return 'Devuelto';
    }
  }

  String get tipoCargaDisplayName {
    switch (tipoCarga) {
      case TipoCarga.normal:
        return 'Normal';
      case TipoCarga.fragil:
        return 'Frágil';
      case TipoCarga.perecedera:
        return 'Perecedera';
      case TipoCarga.peligrosa:
        return 'Peligrosa';
    }
  }

  bool get isEntregado => estado == EncomiendaEstado.entregado;
  bool get isEnTransito => estado == EncomiendaEstado.enTransito;
  bool get isEnReparto => estado == EncomiendaEstado.enReparto;
  bool get isPendiente => estado == EncomiendaEstado.registrado;

  Encomienda copyWith({
    String? id,
    String? codigoSeguimiento,
    String? remitenteNombre,
    String? remitenteTelefono,
    String? remitenteDireccion,
    String? destinatarioNombre,
    String? destinatarioTelefono,
    String? destinatarioDireccion,
    double? peso,
    double? volumen,
    String? destino,
    TipoCarga? tipoCarga,
    double? tarifa,
    EncomiendaEstado? estado,
    String? vehiculoId,
    String? repartidorId,
    DateTime? fechaRegistro,
    DateTime? fechaEntrega,
    String? observaciones,
    String? qrCode,
    String? firmaDigital,
    String? fotoEvidencia,
    double? latitudEntrega,
    double? longitudEntrega,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Encomienda(
      id: id ?? this.id,
      codigoSeguimiento: codigoSeguimiento ?? this.codigoSeguimiento,
      remitenteNombre: remitenteNombre ?? this.remitenteNombre,
      remitenteTelefono: remitenteTelefono ?? this.remitenteTelefono,
      remitenteDireccion: remitenteDireccion ?? this.remitenteDireccion,
      destinatarioNombre: destinatarioNombre ?? this.destinatarioNombre,
      destinatarioTelefono: destinatarioTelefono ?? this.destinatarioTelefono,
      destinatarioDireccion: destinatarioDireccion ?? this.destinatarioDireccion,
      peso: peso ?? this.peso,
      volumen: volumen ?? this.volumen,
      destino: destino ?? this.destino,
      tipoCarga: tipoCarga ?? this.tipoCarga,
      tarifa: tarifa ?? this.tarifa,
      estado: estado ?? this.estado,
      vehiculoId: vehiculoId ?? this.vehiculoId,
      repartidorId: repartidorId ?? this.repartidorId,
      fechaRegistro: fechaRegistro ?? this.fechaRegistro,
      fechaEntrega: fechaEntrega ?? this.fechaEntrega,
      observaciones: observaciones ?? this.observaciones,
      qrCode: qrCode ?? this.qrCode,
      firmaDigital: firmaDigital ?? this.firmaDigital,
      fotoEvidencia: fotoEvidencia ?? this.fotoEvidencia,
      latitudEntrega: latitudEntrega ?? this.latitudEntrega,
      longitudEntrega: longitudEntrega ?? this.longitudEntrega,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}