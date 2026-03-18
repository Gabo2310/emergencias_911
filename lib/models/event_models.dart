// Gabriel Mancebo 2023-0252

class EmergencyEvent {
  int? id;
  String titulo;
  String descripcion;
  String fecha;
  String? fotoPath;

  EmergencyEvent({
    this.id,
    required this.titulo,
    required this.descripcion,
    required this.fecha,
    this.fotoPath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titulo': titulo,
      'descripcion': descripcion,
      'fecha': fecha,
      'fotoPath': fotoPath,
    };
  }

  factory EmergencyEvent.fromMap(Map<String, dynamic> map) {
    return EmergencyEvent(
      id: map['id'],
      titulo: map['titulo'],
      descripcion: map['descripcion'],
      fecha: map['fecha'],
      fotoPath: map['fotoPath'],
    );
  }
}
