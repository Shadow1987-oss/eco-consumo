class Compra {
  final int? id;
  final int usuarioId;
  final String producto;
  final String categoria;
  final double precio;
  final bool esNecesaria;
  final DateTime fecha;
  final String? notas;

  Compra({
    this.id,
    required this.usuarioId,
    required this.producto,
    required this.categoria,
    required this.precio,
    required this.esNecesaria,
    DateTime? fecha,
    this.notas,
  }) : fecha = fecha ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuarioId': usuarioId,
      'producto': producto,
      'categoria': categoria,
      'precio': precio,
      'esNecesaria': esNecesaria ? 1 : 0,
      'fecha': fecha.toIso8601String(),
      'notas': notas,
    };
  }

  factory Compra.fromMap(Map<String, dynamic> map) {
    return Compra(
      id: map['id'],
      usuarioId: map['usuarioId'],
      producto: map['producto'],
      categoria: map['categoria'],
      precio: map['precio'],
      esNecesaria: map['esNecesaria'] == 1,
      fecha: DateTime.parse(map['fecha']),
      notas: map['notas'],
    );
  }
}
