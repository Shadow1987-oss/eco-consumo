class Usuario {
  final int? id;
  final String nombre;
  final String email;
  final String password;
  final DateTime fechaRegistro;
  int puntos;
  int nivel;

  Usuario({
    this.id,
    required this.nombre,
    required this.email,
    required this.password,
    DateTime? fechaRegistro,
    this.puntos = 0,
    this.nivel = 1,
  }) : fechaRegistro = fechaRegistro ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
      'password': password,
      'fechaRegistro': fechaRegistro.toIso8601String(),
      'puntos': puntos,
      'nivel': nivel,
    };
  }

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      id: map['id'],
      nombre: map['nombre'],
      email: map['email'],
      password: map['password'],
      fechaRegistro: DateTime.parse(map['fechaRegistro']),
      puntos: map['puntos'] ?? 0,
      nivel: map['nivel'] ?? 1,
    );
  }
}
