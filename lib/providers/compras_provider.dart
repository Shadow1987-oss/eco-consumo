import 'package:flutter/foundation.dart';
import '../models/compra.dart';
import '../services/database_service.dart';
import 'auth_provider.dart';

class ComprasProvider with ChangeNotifier {
  final DatabaseService _dbService = DatabaseService.instance;
  final AuthProvider _authProvider;
  List<Compra> _compras = [];
  bool _isLoading = false;

  ComprasProvider(this._authProvider);

  List<Compra> get compras => _compras;
  bool get isLoading => _isLoading;

  Future<void> cargarCompras() async {
    if (_authProvider.usuarioActual == null) return;

    _isLoading = true;
    notifyListeners();

    _compras = await _dbService.getComprasPorUsuario(
      _authProvider.usuarioActual!.id!,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> agregarCompra(Compra compra) async {
    if (_authProvider.usuarioActual == null) return;

    _isLoading = true;
    notifyListeners();

    final nuevaCompra = await _dbService.crearCompra(compra);
    _compras.insert(0, nuevaCompra);

    // Otorgar puntos
    int puntos = compra.esNecesaria ? 10 : -5;
    await _authProvider.actualizarPuntos(puntos);

    _isLoading = false;
    notifyListeners();
  }

  Future<void> eliminarCompra(int id) async {
    _isLoading = true;
    notifyListeners();

    await _dbService.eliminarCompra(id);
    _compras.removeWhere((c) => c.id == id);

    _isLoading = false;
    notifyListeners();
  }

  List<Compra> getComprasPorMes(DateTime mes) {
    final inicioMes = DateTime(mes.year, mes.month, 1);
    final finMes = DateTime(mes.year, mes.month + 1, 0, 23, 59, 59);

    return _compras.where((compra) {
      return compra.fecha.isAfter(inicioMes) &&
          compra.fecha.isBefore(finMes);
    }).toList();
  }

  Map<String, double> getEstadisticasPorCategoria(DateTime mes) {
    final comprasMes = getComprasPorMes(mes);
    final Map<String, double> stats = {};

    for (var compra in comprasMes) {
      stats[compra.categoria] = (stats[compra.categoria] ?? 0) + compra.precio;
    }

    return stats;
  }

  double getTotalGastado(DateTime mes) {
    final comprasMes = getComprasPorMes(mes);
    return comprasMes.fold(0.0, (sum, compra) => sum + compra.precio);
  }

  double getPorcentajeNecesarias(DateTime mes) {
    final comprasMes = getComprasPorMes(mes);
    if (comprasMes.isEmpty) return 0;

    final necesarias = comprasMes.where((c) => c.esNecesaria).length;
    return (necesarias / comprasMes.length) * 100;
  }

  int getComprasInnecesariasEvitadas(DateTime mes) {
    final comprasMes = getComprasPorMes(mes);
    return comprasMes.where((c) => c.esNecesaria).length;
  }
}
