import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/usuario.dart';
import '../models/compra.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('ecoconsumo.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';
    const realType = 'REAL NOT NULL';

    await db.execute('''
      CREATE TABLE usuarios (
        id $idType,
        nombre $textType,
        email $textType UNIQUE,
        password $textType,
        fechaRegistro $textType,
        puntos $intType,
        nivel $intType
      )
    ''');

    await db.execute('''
      CREATE TABLE compras (
        id $idType,
        usuarioId $intType,
        producto $textType,
        categoria $textType,
        precio $realType,
        esNecesaria $intType,
        fecha $textType,
        notas TEXT,
        FOREIGN KEY (usuarioId) REFERENCES usuarios (id) ON DELETE CASCADE
      )
    ''');
  }

  // Métodos para Usuarios
  Future<Usuario> crearUsuario(Usuario usuario) async {
    final db = await database;
    final id = await db.insert('usuarios', usuario.toMap());
    return Usuario(
      id: id,
      nombre: usuario.nombre,
      email: usuario.email,
      password: usuario.password,
      fechaRegistro: usuario.fechaRegistro,
      puntos: usuario.puntos,
      nivel: usuario.nivel,
    );
  }

  Future<Usuario?> getUsuarioPorEmail(String email) async {
    final db = await database;
    final maps = await db.query(
      'usuarios',
      where: 'email = ?',
      whereArgs: [email],
    );

    if (maps.isNotEmpty) {
      return Usuario.fromMap(maps.first);
    }
    return null;
  }

  Future<Usuario?> getUsuario(int id) async {
    final db = await database;
    final maps = await db.query(
      'usuarios',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return Usuario.fromMap(maps.first);
    }
    return null;
  }

  Future<int> actualizarUsuario(Usuario usuario) async {
    final db = await database;
    return db.update(
      'usuarios',
      usuario.toMap(),
      where: 'id = ?',
      whereArgs: [usuario.id],
    );
  }

  // Métodos para Compras
  Future<Compra> crearCompra(Compra compra) async {
    final db = await database;
    final id = await db.insert('compras', compra.toMap());
    return Compra(
      id: id,
      usuarioId: compra.usuarioId,
      producto: compra.producto,
      categoria: compra.categoria,
      precio: compra.precio,
      esNecesaria: compra.esNecesaria,
      fecha: compra.fecha,
      notas: compra.notas,
    );
  }

  Future<List<Compra>> getComprasPorUsuario(int usuarioId) async {
    final db = await database;
    final maps = await db.query(
      'compras',
      where: 'usuarioId = ?',
      whereArgs: [usuarioId],
      orderBy: 'fecha DESC',
    );

    return List.generate(maps.length, (i) => Compra.fromMap(maps[i]));
  }

  Future<List<Compra>> getComprasPorMes(int usuarioId, DateTime mes) async {
    final db = await database;
    final inicioMes = DateTime(mes.year, mes.month, 1);
    final finMes = DateTime(mes.year, mes.month + 1, 0, 23, 59, 59);

    final maps = await db.query(
      'compras',
      where: 'usuarioId = ? AND fecha >= ? AND fecha <= ?',
      whereArgs: [
        usuarioId,
        inicioMes.toIso8601String(),
        finMes.toIso8601String(),
      ],
      orderBy: 'fecha DESC',
    );

    return List.generate(maps.length, (i) => Compra.fromMap(maps[i]));
  }

  Future<int> eliminarCompra(int id) async {
    final db = await database;
    return await db.delete(
      'compras',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<Map<String, double>> getEstadisticasPorCategoria(
      int usuarioId, DateTime mes) async {
    final compras = await getComprasPorMes(usuarioId, mes);
    final Map<String, double> stats = {};

    for (var compra in compras) {
      stats[compra.categoria] = (stats[compra.categoria] ?? 0) + compra.precio;
    }

    return stats;
  }

  Future<void> close() async {
    final db = await database;
    db.close();
  }
}
