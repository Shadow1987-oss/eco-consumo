# Desarrollo Técnico - EcoConsumo

## Arquitectura del Proyecto

### Patrón de Diseño: Provider (State Management)

El proyecto utiliza el patrón Provider para gestión de estado, siguiendo la arquitectura:

```
UI Layer (Screens) 
    ↓
Provider Layer (State Management)
    ↓
Service Layer (Business Logic)
    ↓
Data Layer (SQLite Database)
```

### Flujo de Datos

#### Autenticación:
```
LoginScreen 
  → AuthProvider.iniciarSesion()
    → AuthService.verifyPassword()
    → DatabaseService.getUsuarioPorEmail()
      → SQLite Query
```

#### Registro de Compras:
```
AgregarCompraScreen
  → ComprasProvider.agregarCompra()
    → DatabaseService.crearCompra()
      → SQLite Insert
    → AuthProvider.actualizarPuntos()
      → DatabaseService.actualizarUsuario()
```

## Modelos de Datos

### Usuario
```dart
class Usuario {
  int? id;
  String nombre;
  String email;
  String password;      // Hasheado con SHA-256
  DateTime fechaRegistro;
  int puntos;          // Sistema de gamificación
  int nivel;           // Calculado automáticamente
}
```

### Compra
```dart
class Compra {
  int? id;
  int usuarioId;       // Foreign Key
  String producto;
  String categoria;
  double precio;
  bool esNecesaria;    // Determina puntos
  DateTime fecha;
  String? notas;
}
```

### Logro
```dart
class Logro {
  String id;
  String nombre;
  String descripcion;
  String icono;
  int puntosRequeridos;
  bool desbloqueado;   // Calculado dinámicamente
}
```

## Base de Datos SQLite

### Schema

```sql
-- Tabla de usuarios
CREATE TABLE usuarios (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nombre TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password TEXT NOT NULL,
  fechaRegistro TEXT NOT NULL,
  puntos INTEGER NOT NULL,
  nivel INTEGER NOT NULL
);

-- Tabla de compras
CREATE TABLE compras (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  usuarioId INTEGER NOT NULL,
  producto TEXT NOT NULL,
  categoria TEXT NOT NULL,
  precio REAL NOT NULL,
  esNecesaria INTEGER NOT NULL,
  fecha TEXT NOT NULL,
  notas TEXT,
  FOREIGN KEY (usuarioId) REFERENCES usuarios (id) ON DELETE CASCADE
);
```

### Índices Recomendados (Futuro)
```sql
CREATE INDEX idx_compras_usuario ON compras(usuarioId);
CREATE INDEX idx_compras_fecha ON compras(fecha);
CREATE INDEX idx_usuarios_email ON usuarios(email);
```

## Providers en Detalle

### AuthProvider

**Responsabilidades:**
- Gestión de autenticación
- Persistencia de sesión
- Actualización de puntos y nivel
- Estado de carga

**Métodos principales:**
```dart
Future<void> inicializarSesion()
Future<bool> registrar({nombre, email, password})
Future<bool> iniciarSesion({email, password})
Future<void> cerrarSesion()
Future<void> actualizarPuntos(int puntos)
```

**Estado:**
```dart
Usuario? _usuarioActual
bool _isLoading
```

### ComprasProvider

**Responsabilidades:**
- CRUD de compras
- Filtrado por mes
- Cálculo de estadísticas
- Integración con sistema de puntos

**Métodos principales:**
```dart
Future<void> cargarCompras()
Future<void> agregarCompra(Compra compra)
Future<void> eliminarCompra(int id)
List<Compra> getComprasPorMes(DateTime mes)
Map<String, double> getEstadisticasPorCategoria(DateTime mes)
double getTotalGastado(DateTime mes)
double getPorcentajeNecesarias(DateTime mes)
```

## Servicios

### DatabaseService (Singleton)

**Patrón:** Singleton
```dart
static final DatabaseService instance = DatabaseService._init();
```

**Operaciones CRUD:**
- `crearUsuario()`: INSERT nuevo usuario
- `getUsuarioPorEmail()`: SELECT por email
- `actualizarUsuario()`: UPDATE puntos/nivel
- `crearCompra()`: INSERT nueva compra
- `getComprasPorUsuario()`: SELECT todas las compras
- `getComprasPorMes()`: SELECT con filtro de fecha
- `eliminarCompra()`: DELETE compra

### AuthService

**Hash de Contraseñas:**
```dart
String hashPassword(String password) {
  final bytes = utf8.encode(password);
  final digest = sha256.convert(bytes);
  return digest.toString();
}
```

## Navegación

### Rutas Principales

```
SplashScreen (inicial)
  ├─→ LoginScreen (no autenticado)
  │     └─→ RegistroScreen
  │           └─→ LoginScreen (después del registro)
  │
  └─→ HomeScreen (autenticado)
        ├─→ ComprasScreen (tab 0)
        │     └─→ AgregarCompraScreen
        ├─→ EstadisticasScreen (tab 1)
        └─→ PerfilScreen (tab 2)
              └─→ LoginScreen (logout)
```

### Stack de Navegación

```dart
// Login/Registro → Home (replace)
Navigator.of(context).pushReplacement(
  MaterialPageRoute(builder: (_) => const HomeScreen()),
);

// Agregar compra (push normal)
Navigator.push(
  context,
  MaterialPageRoute(builder: (_) => const AgregarCompraScreen()),
);

// Logout (remove all, replace)
Navigator.of(context).pushAndRemoveUntil(
  MaterialPageRoute(builder: (_) => const LoginScreen()),
  (route) => false,
);
```

## Sistema de Puntos

### Lógica de Puntos

```dart
// Compra necesaria
if (esNecesaria) {
  puntos += 10;
}
// Compra innecesaria
else {
  puntos -= 5;
}

// Actualizar nivel
nivel = (puntos / 100).floor() + 1;
```

### Progreso al Siguiente Nivel

```dart
int puntosEnNivelActual = puntos % 100;
double progreso = puntosEnNivelActual / 100;
```

## Gráficos y Visualizaciones

### fl_chart - PieChart

**Datos de Entrada:**
```dart
Map<String, double> estadisticas = {
  'Alimentos': 150.50,
  'Transporte': 80.00,
  'Entretenimiento': 45.75,
};
```

**Conversión a PieChartSectionData:**
```dart
List<PieChartSectionData> buildSections(Map<String, double> data) {
  final total = data.values.fold(0.0, (sum, value) => sum + value);
  
  return data.entries.map((entry) {
    final percentage = (entry.value / total) * 100;
    
    return PieChartSectionData(
      color: getColor(entry.key),
      value: entry.value,
      title: '${percentage.toStringAsFixed(1)}%',
      radius: 100,
    );
  }).toList();
}
```

## Formateo de Datos

### Números y Moneda

```dart
import 'package:intl/intl.dart';

// Formato de moneda
final formatter = NumberFormat.currency(
  symbol: '\$', 
  decimalDigits: 2
);
formatter.format(123.45); // "$123.45"
```

### Fechas

```dart
import 'package:intl/intl.dart';

// Formato de fecha
final dateFormatter = DateFormat('dd/MM/yyyy');
dateFormatter.format(DateTime.now()); // "21/11/2025"

// Formato de mes
final mesFormatter = DateFormat('MMMM yyyy', 'es');
mesFormatter.format(DateTime.now()); // "noviembre 2025"
```

## Validaciones

### Formularios

```dart
TextFormField(
  validator: (value) {
    // Requerido
    if (value == null || value.isEmpty) {
      return 'Campo requerido';
    }
    
    // Email
    if (!value.contains('@')) {
      return 'Email inválido';
    }
    
    // Longitud mínima
    if (value.length < 6) {
      return 'Mínimo 6 caracteres';
    }
    
    // Número válido
    final numero = double.tryParse(value);
    if (numero == null || numero <= 0) {
      return 'Número inválido';
    }
    
    return null;
  },
)
```

## Manejo de Estado Asíncrono

### Pattern: Loading State

```dart
class Provider extends ChangeNotifier {
  bool _isLoading = false;
  
  Future<void> operacionAsincrona() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      // Operación
      await someAsyncWork();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
```

### UI Response

```dart
Consumer<Provider>(
  builder: (context, provider, child) {
    if (provider.isLoading) {
      return CircularProgressIndicator();
    }
    return ContentWidget();
  },
)
```

## Mejores Prácticas Implementadas

### 1. Separation of Concerns
- Models: Solo datos
- Providers: Lógica de estado
- Services: Lógica de negocio
- Screens: Solo UI

### 2. Single Responsibility
Cada clase tiene una responsabilidad única

### 3. DRY (Don't Repeat Yourself)
- Widgets reutilizables
- Métodos helper compartidos
- Constantes centralizadas

### 4. Error Handling
```dart
try {
  await rieskyOperation();
  return true;
} catch (e) {
  print('Error: $e');
  return false;
} finally {
  cleanup();
}
```

### 5. Null Safety
Todo el código utiliza null safety de Dart:
```dart
Usuario? usuario; // Puede ser null
String nombre;    // No puede ser null
```

## Testing (Futuro)

### Unit Tests
```dart
test('Calcular puntos correctamente', () {
  final compra = Compra(esNecesaria: true);
  expect(calcularPuntos(compra), 10);
});
```

### Widget Tests
```dart
testWidgets('Login muestra campos', (tester) async {
  await tester.pumpWidget(LoginScreen());
  expect(find.byType(TextFormField), findsNWidgets(2));
});
```

### Integration Tests
```dart
testWidgets('Flujo completo de compra', (tester) async {
  // Login → Agregar compra → Verificar en lista
});
```

## Optimizaciones

### Performance

1. **Lazy Loading**: Solo cargar datos cuando se necesitan
2. **Pagination**: Implementar paginación para listas largas (futuro)
3. **Indexing**: Índices en BD para queries frecuentes
4. **Caching**: Provider mantiene datos en memoria

### Memory Management

1. **Dispose Controllers**: Todos los controllers se disponen
2. **Stream Subscriptions**: Cancelar cuando no se usen
3. **Image Caching**: Usar cached_network_image (futuro)

## Debugging

### Provider DevTools

```dart
// Ver estado actual
print(Provider.of<AuthProvider>(context, listen: false).usuarioActual);
```

### Database Inspection

```dart
// Ver path de BD
final dbPath = await getDatabasesPath();
print('Database: $dbPath/ecoconsumo.db');
```

## Configuración de Desarrollo

### Debug Mode
```bash
flutter run --debug
```

### Release Mode
```bash
flutter run --release
```

### Build para Producción
```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release
```

## Variables de Entorno (Futuro)

```dart
// .env
API_KEY=your_api_key
BASE_URL=https://api.example.com
```

## CI/CD (Futuro)

### GitHub Actions
```yaml
name: Flutter CI
on: [push, pull_request]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test
      - run: flutter build apk
```

## Migración de Datos

### Actualizar Schema
```dart
Future<void> _createDB(Database db, int version) async {
  // version 1: Schema inicial
  if (version >= 1) {
    await db.execute('''CREATE TABLE usuarios...''');
  }
  
  // version 2: Agregar nueva columna
  if (version >= 2) {
    await db.execute('''ALTER TABLE usuarios ADD COLUMN avatar TEXT''');
  }
}
```

## Recursos Adicionales

### Dependencias Principales

- **provider**: ^6.1.5+1
- **sqflite**: ^2.4.2
- **fl_chart**: ^1.1.1
- **shared_preferences**: ^2.5.3
- **intl**: ^0.20.2
- **crypto**: ^3.0.7

### Documentación

- [Flutter Docs](https://docs.flutter.dev/)
- [Provider Package](https://pub.dev/packages/provider)
- [SQLite](https://www.sqlite.org/docs.html)
- [fl_chart](https://pub.dev/packages/fl_chart)

---

Desarrollado con Flutter 🎯
