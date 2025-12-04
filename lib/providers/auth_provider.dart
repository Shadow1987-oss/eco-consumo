import 'package:flutter/foundation.dart';
import '../models/usuario.dart';
import '../services/database_service.dart';
import '../services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider with ChangeNotifier {
  Usuario? _usuarioActual;
  final DatabaseService _dbService = DatabaseService.instance;
  final AuthService _authService = AuthService();
  bool _isLoading = false;

  Usuario? get usuarioActual => _usuarioActual;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _usuarioActual != null;

  Future<void> inicializarSesion() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final usuarioId = prefs.getInt('usuario_id');

    if (usuarioId != null) {
      _usuarioActual = await _dbService.getUsuario(usuarioId);
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> registrar({
    required String nombre,
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      // Verificar si el email ya existe
      final usuarioExistente = await _dbService.getUsuarioPorEmail(email);
      if (usuarioExistente != null) {
        _isLoading = false;
        notifyListeners();
        return false;
      }

      // Crear nuevo usuario
      final hashedPassword = _authService.hashPassword(password);
      final nuevoUsuario = Usuario(
        nombre: nombre,
        email: email,
        password: hashedPassword,
      );

      _usuarioActual = await _dbService.crearUsuario(nuevoUsuario);

      // Guardar sesión
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('usuario_id', _usuarioActual!.id!);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> iniciarSesion({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();

      final usuario = await _dbService.getUsuarioPorEmail(email);
      if (usuario == null) {
        _isLoading = false;
        notifyListeners();
        return false;
      }

      if (!_authService.verifyPassword(password, usuario.password)) {
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _usuarioActual = usuario;

      // Guardar sesión
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('usuario_id', _usuarioActual!.id!);

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> cerrarSesion() async {
    _usuarioActual = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('usuario_id');
    notifyListeners();
  }

  Future<void> actualizarPuntos(int puntos) async {
    if (_usuarioActual == null) return;

    _usuarioActual!.puntos += puntos;
    
    // Calcular nivel (cada 100 puntos = 1 nivel)
    _usuarioActual!.nivel = (_usuarioActual!.puntos / 100).floor() + 1;

    await _dbService.actualizarUsuario(_usuarioActual!);
    notifyListeners();
  }
}
