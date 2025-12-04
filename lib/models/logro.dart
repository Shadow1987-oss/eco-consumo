class Logro {
  final String id;
  final String nombre;
  final String descripcion;
  final String icono;
  final int puntosRequeridos;
  final bool desbloqueado;

  Logro({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.icono,
    required this.puntosRequeridos,
    this.desbloqueado = false,
  });

  static List<Logro> logrosDisponibles() {
    return [
      Logro(
        id: 'primer_registro',
        nombre: 'Primer Paso',
        descripcion: 'Registraste tu primera compra',
        icono: '🎯',
        puntosRequeridos: 0,
      ),
      Logro(
        id: 'comprador_consciente',
        nombre: 'Comprador Consciente',
        descripcion: '10 compras necesarias registradas',
        icono: '🌱',
        puntosRequeridos: 50,
      ),
      Logro(
        id: 'eco_warrior',
        nombre: 'Eco Warrior',
        descripcion: '80% de compras necesarias este mes',
        icono: '⚡',
        puntosRequeridos: 100,
      ),
      Logro(
        id: 'maestro_ahorro',
        nombre: 'Maestro del Ahorro',
        descripcion: 'Evitaste 10 compras innecesarias',
        icono: '💰',
        puntosRequeridos: 150,
      ),
      Logro(
        id: 'guardian_planeta',
        nombre: 'Guardián del Planeta',
        descripcion: 'Alcanzaste nivel 5',
        icono: '🌍',
        puntosRequeridos: 250,
      ),
    ];
  }
}
