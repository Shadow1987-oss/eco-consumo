# 📱 DOCUMENTACIÓN TÉCNICA - ECOCONSUMO

**Aplicación Móvil Multiplataforma para Consumo Consciente**

**Versión:** 1.0.0  
**Fecha:** 21 de noviembre de 2025  
**Desarrollador:** DarkW  
**Framework:** Flutter 3.24.5 (Dart 3.5.4)

---

## 📋 ÍNDICE

1. [Diagrama de Clases](#1-diagrama-de-clases)
2. [Modelo de Datos (Base de Datos)](#2-modelo-de-datos)
3. [Arquitectura de Software](#3-arquitectura-de-software)
4. [Integración de Sensores](#4-integración-de-sensores)
5. [Implementación de APIs](#5-implementación-de-apis)
6. [Recursos Multimedia](#6-recursos-multimedia)
7. [Librerías y Toolkits](#7-librerías-y-toolkits)
8. [Mecanismos de Seguridad](#8-mecanismos-de-seguridad)
9. [Prototipado y Diseño UI](#9-prototipado-y-diseño-ui)
10. [Empaquetado y Distribución](#10-empaquetado-y-distribución)

---

## 1. DIAGRAMA DE CLASES

### 1.1 Diagrama UML - Modelos

```
┌─────────────────────────────┐
│        Usuario              │
├─────────────────────────────┤
│ - id: int?                  │
│ - nombre: String            │
│ - email: String             │
│ - password: String          │
│ - fechaRegistro: DateTime   │
│ - puntos: int               │
│ - nivel: int                │
├─────────────────────────────┤
│ + toMap(): Map              │
│ + fromMap(): Usuario        │
│ + getNivel(): int           │
│ + getPuntosProximoNivel()   │
└─────────────────────────────┘
           │
           │ 1
           │
           │ *
           ▼
┌─────────────────────────────┐
│        Compra               │
├─────────────────────────────┤
│ - id: int?                  │
│ - usuarioId: int            │
│ - producto: String          │
│ - categoria: String         │
│ - precio: double            │
│ - fecha: DateTime           │
│ - esNecesaria: bool         │
│ - notas: String?            │
├─────────────────────────────┤
│ + toMap(): Map              │
│ + fromMap(): Compra         │
│ + getPuntos(): int          │
└─────────────────────────────┘

┌─────────────────────────────┐
│         Logro               │
├─────────────────────────────┤
│ - id: String                │
│ - titulo: String            │
│ - descripcion: String       │
│ - icono: IconData           │
│ - desbloqueado: bool        │
│ - progreso: int             │
│ - meta: int                 │
├─────────────────────────────┤
│ + estaCompleto(): bool      │
│ + getProgresoPorcentaje()   │
└─────────────────────────────┘
```

### 1.2 Diagrama UML - Servicios

```
┌──────────────────────────────┐
│   DatabaseService            │
│   <<Singleton>>              │
├──────────────────────────────┤
│ - _database: Database?       │
│ + instance: DatabaseService  │
├──────────────────────────────┤
│ + crearUsuario()             │
│ + obtenerUsuarioPorEmail()   │
│ + actualizarUsuario()        │
│ + crearCompra()              │
│ + getComprasPorUsuario()     │
│ + getComprasPorMes()         │
│ + getEstadisticasCategoria() │
│ + eliminarCompra()           │
└──────────────────────────────┘

┌──────────────────────────────┐
│      AuthService             │
├──────────────────────────────┤
│ + hashPassword(String)       │
│ + verifyPassword()           │
└──────────────────────────────┘

┌──────────────────────────────┐
│       APIService             │
├──────────────────────────────┤
│ - _baseUrl: String           │
├──────────────────────────────┤
│ + buscarProductoPorCodigo()  │
│ + buscarProductosPorNombre() │
│ + obtenerEstadisticas()      │
│ - _calcularHuellaCarbono()   │
│ - _esProductoEcologico()     │
│ - _obtenerInfoNutricional()  │
└──────────────────────────────┘
```

### 1.3 Diagrama UML - Providers

```
┌──────────────────────────────────┐
│      AuthProvider                │
│      extends ChangeNotifier      │
├──────────────────────────────────┤
│ - _usuarioActual: Usuario?       │
│ - _isLoading: bool               │
├──────────────────────────────────┤
│ + iniciarSesion()                │
│ + registrar()                    │
│ + cerrarSesion()                 │
│ + actualizarPuntos()             │
│ + cargarSesion()                 │
└──────────────────────────────────┘

┌──────────────────────────────────┐
│    ComprasProvider               │
│    extends ChangeNotifier        │
├──────────────────────────────────┤
│ - _compras: List<Compra>         │
│ - _authProvider: AuthProvider    │
│ - _isLoading: bool               │
├──────────────────────────────────┤
│ + agregarCompra()                │
│ + cargarCompras()                │
│ + getComprasPorMes()             │
│ + getEstadisticasCategoria()     │
│ + getPorcentajeNecesarias()      │
│ + eliminarCompra()               │
└──────────────────────────────────┘
```

---

## 2. MODELO DE DATOS

### 2.1 Esquema de Base de Datos SQLite

```sql
-- Tabla: usuarios
CREATE TABLE usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    fechaRegistro TEXT NOT NULL,
    puntos INTEGER NOT NULL DEFAULT 0,
    nivel INTEGER NOT NULL DEFAULT 1
);

-- Tabla: compras
CREATE TABLE compras (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuarioId INTEGER NOT NULL,
    producto TEXT NOT NULL,
    categoria TEXT NOT NULL,
    precio REAL NOT NULL,
    fecha TEXT NOT NULL,
    esNecesaria INTEGER NOT NULL,  -- 0 = false, 1 = true
    notas TEXT,
    FOREIGN KEY (usuarioId) REFERENCES usuarios(id)
        ON DELETE CASCADE
);

-- Índices para optimización
CREATE INDEX idx_compras_usuario ON compras(usuarioId);
CREATE INDEX idx_compras_fecha ON compras(fecha);
CREATE INDEX idx_usuarios_email ON usuarios(email);
```

### 2.2 Diagrama Entidad-Relación

```
┌────────────────┐           ┌────────────────┐
│   USUARIOS     │ 1       * │    COMPRAS     │
├────────────────┤───────────┤────────────────┤
│ PK id          │           │ PK id          │
│    nombre      │           │ FK usuarioId   │
│    email       │           │    producto    │
│    password    │           │    categoria   │
│ fechaRegistro  │           │    precio      │
│    puntos      │           │    fecha       │
│    nivel       │           │  esNecesaria   │
└────────────────┘           │    notas       │
                             └────────────────┘
```

### 2.3 Reglas de Negocio

1. **Puntos y Gamificación:**
   - Compra necesaria: +10 puntos
   - Compra innecesaria: -5 puntos
   - Nivel = ⌊puntos / 100⌋ + 1

2. **Validaciones:**
   - Email único por usuario
   - Precio > 0
   - Contraseña hasheada con SHA-256

3. **Categorías Predefinidas:**
   - Alimentos, Ropa, Electrónica, Hogar, Transporte, Entretenimiento, Salud, Educación, Otro

---

## 3. ARQUITECTURA DE SOFTWARE

### 3.1 Patrón Arquitectónico: Clean Architecture + MVVM

```
┌─────────────────────────────────────────────────┐
│              PRESENTATION LAYER                 │
│  ┌──────────────┐  ┌──────────────────────┐    │
│  │  Screens/    │──│  Widgets/            │    │
│  │  UI          │  │  Components          │    │
│  └──────────────┘  └──────────────────────┘    │
└────────────┬────────────────────────────────────┘
             │
             ▼
┌─────────────────────────────────────────────────┐
│            BUSINESS LOGIC LAYER                 │
│  ┌──────────────┐  ┌──────────────────────┐    │
│  │  Providers/  │  │  Models/             │    │
│  │  State Mgmt  │  │  Entities            │    │
│  └──────────────┘  └──────────────────────┘    │
└────────────┬────────────────────────────────────┘
             │
             ▼
┌─────────────────────────────────────────────────┐
│               DATA LAYER                        │
│  ┌──────────────┐  ┌──────────────────────┐    │
│  │  Services/   │  │  External APIs       │    │
│  │  Database    │  │  (Open Food Facts)   │    │
│  └──────────────┘  └──────────────────────┘    │
└─────────────────────────────────────────────────┘
```

### 3.2 Flujo de Datos

```
Usuario → Screen → Provider → Service → Database/API
                     ↓
                  notifyListeners()
                     ↓
                Consumer Widget → UI Update
```

### 3.3 Diagrama de Secuencia - Agregar Compra con Escaneo

```
Usuario    AgregarCompraScreen  ScannerScreen  APIService  ComprasProvider  DatabaseService
  │                │                  │             │             │               │
  │─────"Tap Escanear"────────────────>│            │             │               │
  │                │                   │            │             │               │
  │                │─────Navigator.push()──────────>│             │               │
  │                │                   │            │             │               │
  │                │                   │──onDetect()│             │               │
  │                │                   │            │             │               │
  │                │                   │─buscarProductoPorCodigo()>│               │
  │                │                   │            │             │               │
  │                │                   │<────ProductoAPI──────────│               │
  │                │                   │            │             │               │
  │                │<──Navigator.pop(resultado)─────│             │               │
  │                │                   │            │             │               │
  │                │─setState()────────────────────────────────────>              │
  │                │  (llenar form)    │            │             │               │
  │                │                   │            │             │               │
  │────"Tap Guardar"────────────────────────────────────>          │               │
  │                │                   │            │             │               │
  │                │                   │            │─agregarCompra()────────────>│
  │                │                   │            │             │               │
  │                │                   │            │             │<──Compra creada─
  │                │                   │            │             │               │
  │                │                   │            │<notifyListeners()───────────│
  │                │                   │            │             │               │
  │<─SnackBar: "Compra registrada +10 puntos"──────────────────────               │
```

---

## 4. INTEGRACIÓN DE SENSORES

### 4.1 Sensor: Cámara

**Hardware utilizado:** Cámara trasera/frontal del dispositivo móvil

**Librería:** `mobile_scanner: ^3.5.7`

**Funcionalidades implementadas:**

1. **Escaneo de Códigos de Barras**
   - Formatos soportados: EAN-13, UPC-A, QR Code, Code 128, Code 39
   - Detección automática en tiempo real
   - Vibración al detectar código (opcional)

2. **Controles de Cámara**
   - Toggle flash/linterna
   - Cambio entre cámara frontal/trasera
   - Enfoque automático

3. **Permisos Requeridos (Android)**
   ```xml
   <uses-permission android:name="android.permission.CAMERA"/>
   <uses-feature android:name="android.hardware.camera"/>
   <uses-feature android:name="android.hardware.camera.autofocus"/>
   ```

**Código de Implementación:**

```dart
// Scanner Screen
MobileScanner(
  controller: cameraController,
  onDetect: (capture) {
    final List<Barcode> barcodes = capture.barcodes;
    final String? code = barcodes.first.rawValue;
    _buscarProducto(code);
  },
)
```

### 4.2 Acceso a Internet (Sensor de Red)

**Permiso requerido:**
```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

**Uso:** Consulta de API externa para información de productos

---

## 5. IMPLEMENTACIÓN DE APIs

### 5.1 API: Open Food Facts

**URL Base:** `https://world.openfoodfacts.org/api/v2`

**Tipo:** REST API pública y gratuita

**Endpoints utilizados:**

1. **Buscar producto por código de barras:**
   ```
   GET /product/{barcode}
   ```
   
   Ejemplo:
   ```dart
   final response = await http.get(
     Uri.parse('$_baseUrl/product/7501055363803')
   );
   ```

2. **Buscar productos por nombre:**
   ```
   GET /search?search_terms={query}&page_size=10
   ```

**Datos obtenidos:**
- Nombre del producto
- Marca
- Categoría
- Imagen del producto
- Información nutricional (calorías, proteínas, carbohidratos, grasas)
- Etiquetas ecológicas (organic, bio, fair trade)

### 5.2 Procesamiento de Datos API

**Cálculo de Huella de Carbono:**

```dart
double _calcularHuellaCarbono(Map producto) {
  // kg CO₂ por kg de producto según categoría
  if (contiene('carne')) return 27.0;
  if (contiene('lácteos')) return 3.2;
  if (contiene('pescado')) return 5.1;
  if (contiene('frutas')) return 0.9;
  if (contiene('vegetales')) return 0.4;
  if (contiene('cereales')) return 1.1;
  return 2.5; // Promedio
}
```

**Detección de Productos Ecológicos:**

```dart
bool _esProductoEcologico(Map producto) {
  return labels.contains('organic') ||
         labels.contains('ecológico') ||
         labels.contains('bio') ||
         labels.contains('fair trade');
}
```

### 5.3 Manejo de Errores API

```dart
try {
  final response = await http.get(url);
  if (response.statusCode == 200) {
    // Procesar datos
  }
} catch (e) {
  print('Error: $e');
  return null; // Producto no encontrado
}
```

---

## 6. RECURSOS MULTIMEDIA

### 6.1 Imágenes

| Tipo | Fuente | Uso |
|------|--------|-----|
| Íconos | `cupertino_icons: ^1.0.8` | Iconografía de la app |
| Imágenes de productos | API Open Food Facts | Visualización de productos escaneados |
| Ícono de la app | `android/app/src/main/res/mipmap-*/ic_launcher.png` | Launcher de Android |

### 6.2 Gráficas y Visualizaciones

**Librería:** `fl_chart: ^0.68.0`

**Gráficas implementadas:**

1. **Gráfica de Pastel (Pie Chart)**
   - Distribución de compras por categoría
   - Colores dinámicos por categoría
   - Etiquetas con porcentajes

```dart
PieChart(
  PieChartData(
    sections: estadisticas.entries.map((entry) {
      return PieChartSectionData(
        value: entry.value,
        title: '${porcentaje.toStringAsFixed(1)}%',
        color: colores[index],
      );
    }).toList(),
  ),
)
```

### 6.3 Paleta de Colores

```dart
ColorScheme.fromSeed(
  seedColor: Colors.green,
  brightness: Brightness.light,
)
```

**Colores principales:**
- Verde: Acciones positivas (compras necesarias, +puntos)
- Naranja: Advertencias (compras innecesarias, -puntos)
- Gris: Elementos secundarios
- Blanco: Fondos

---

## 7. LIBRERÍAS Y TOOLKITS

### 7.1 Dependencias Principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # Estado y arquitectura
  provider: ^6.1.2              # State management
  
  # Base de datos
  sqflite: ^2.3.3+1             # SQLite database
  path: 1.9.0                   # Path manipulation
  
  # Networking
  http: ^1.1.0                  # HTTP requests
  
  # UI y gráficas
  fl_chart: ^0.68.0             # Charts y gráficas
  cupertino_icons: ^1.0.8       # iOS-style icons
  
  # Hardware
  mobile_scanner: ^3.5.2        # Barcode scanner
  permission_handler: ^11.0.1   # Permisos de dispositivo
  
  # Utilidades
  shared_preferences: ^2.2.3    # Persistencia de sesión
  intl: ^0.19.0                 # Internacionalización
  crypto: ^3.0.3                # Hash SHA-256
```

### 7.2 Dependencias de Desarrollo

```yaml
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0         # Linter de código
```

### 7.3 Configuración del SDK

```yaml
environment:
  sdk: '>=3.0.0 <4.0.0'
```

**Flutter:** 3.24.5  
**Dart:** 3.5.4

---

## 8. MECANISMOS DE SEGURIDAD

### 8.1 Seguridad de Contraseñas

**Algoritmo:** SHA-256 (Secure Hash Algorithm)

**Implementación:**

```dart
import 'dart:convert';
import 'package:crypto/crypto.dart';

String hashPassword(String password) {
  final bytes = utf8.encode(password);
  final hash = sha256.convert(bytes);
  return hash.toString();
}

bool verifyPassword(String password, String hashedPassword) {
  return hashPassword(password) == hashedPassword;
}
```

**Flujo de autenticación:**

1. Usuario registra → Contraseña hasheada → Almacenada en BD
2. Usuario login → Hash de entrada comparado con BD
3. Nunca se almacena contraseña en texto plano

### 8.2 Gestión de Sesiones

**Librería:** `shared_preferences`

```dart
Future<void> guardarSesion(int usuarioId) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('usuarioId', usuarioId);
}

Future<int?> obtenerSesion() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt('usuarioId');
}
```

**Tokens de sesión:** ID de usuario almacenado localmente

### 8.3 Validación de Datos

**Validaciones de formulario:**

```dart
validator: (value) {
  if (value == null || value.isEmpty) {
    return 'Campo requerido';
  }
  if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
      .hasMatch(value)) {
    return 'Email inválido';
  }
  return null;
}
```

### 8.4 Seguridad de Base de Datos

- **SQL Injection:** Prevenido usando queries parametrizadas de sqflite
- **Acceso local:** Base de datos almacenada en `/data/data/com.example.ecoconsumo/databases/`
- **Encriptación:** SQLite sin encriptar (mejora futura: sqlcipher)

### 8.5 Permisos de la Aplicación

**Android (AndroidManifest.xml):**

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.INTERNET"/>
```

**Justificación:**
- `CAMERA`: Escaneo de códigos de barras
- `INTERNET`: Consulta de API de productos

---

## 9. PROTOTIPADO Y DISEÑO UI

### 9.1 Wireframes de Pantallas

#### Pantalla 1: Login
```
┌─────────────────────────┐
│     ECOCONSUMO 🌱      │
├─────────────────────────┤
│                         │
│  ┌───────────────────┐ │
│  │ Email             │ │
│  └───────────────────┘ │
│                         │
│  ┌───────────────────┐ │
│  │ Contraseña        │ │
│  └───────────────────┘ │
│                         │
│  [  INICIAR SESIÓN  ]  │
│                         │
│  ¿No tienes cuenta?     │
│     Regístrate aquí     │
└─────────────────────────┘
```

#### Pantalla 2: Home (Tabs)
```
┌─────────────────────────┐
│    EcoConsumo  [👤]     │
├─────────────────────────┤
│                         │
│  [Tab Compras]          │
│  [Tab Estadísticas]     │
│  [Tab Perfil]           │
│                         │
│  Contenido según tab... │
│                         │
└─────────────────────────┘
│ 🛒   📊   👤           │
└─────────────────────────┘
```

#### Pantalla 3: Agregar Compra
```
┌─────────────────────────┐
│  ← Agregar Compra       │
├─────────────────────────┤
│                         │
│  ┌───────────────────┐ │
│  │ 📷 ESCANEAR      │ │
│  │ CÓDIGO DE BARRAS │ │
│  └───────────────────┘ │
│                         │
│  O ingresa manualmente: │
│                         │
│  Producto: [________]   │
│  Categoría: [v]         │
│  Precio: [________]     │
│  Notas: [________]      │
│                         │
│  ⚪ Necesaria           │
│  ○ Innecesaria          │
│                         │
│  [   GUARDAR COMPRA  ]  │
└─────────────────────────┘
```

#### Pantalla 4: Scanner
```
┌─────────────────────────┐
│  ← Escanear  💡  🔄     │
├─────────────────────────┤
│ Coloca el código dentro │
│      del marco          │
├─────────────────────────┤
│         🎥              │
│     ┌─────────┐         │
│     │         │         │
│     │  MARCO  │         │
│     │         │         │
│     └─────────┘         │
│         🎥              │
└─────────────────────────┘
```

#### Pantalla 5: Estadísticas
```
┌─────────────────────────┐
│  Estadísticas del Mes   │
├─────────────────────────┤
│                         │
│  Total gastado: $1,234  │
│  Compras: 15            │
│                         │
│  ┌─────────────────┐   │
│  │   🥧 GRÁFICA    │   │
│  │   PIE CHART     │   │
│  └─────────────────┘   │
│                         │
│  Por categoría:         │
│  🍎 Alimentos: 40%      │
│  👕 Ropa: 25%           │
│  🏠 Hogar: 20%          │
│  ⚡ Otros: 15%          │
│                         │
│  Compras necesarias: 80%│
└─────────────────────────┘
```

#### Pantalla 6: Perfil
```
┌─────────────────────────┐
│      Mi Perfil          │
├─────────────────────────┤
│                         │
│     👤 Juan Pérez       │
│   juan@email.com        │
│                         │
│  Nivel 5 🎮             │
│  Puntos: 450/500        │
│  [████████░░] 90%       │
│                         │
│  🏆 LOGROS:             │
│  ✅ Primera Compra      │
│  ✅ 10 Compras          │
│  ✅ Eco Warrior         │
│  ⬜ 50 Compras (8/50)   │
│  ⬜ Mes Perfecto        │
│                         │
│  [ CERRAR SESIÓN ]      │
└─────────────────────────┘
```

### 9.2 Especificaciones de Diseño

**Tipografía:**
- Fuente: System default (Roboto en Android, San Francisco en iOS)
- Tamaños:
  - Título: 24px, bold
  - Subtítulo: 18px, medium
  - Cuerpo: 16px, regular
  - Caption: 14px, light

**Espaciado:**
- Padding general: 16px
- Spacing entre elementos: 16px
- Border radius: 8-12px

**Elevación (Material Design):**
- Cards: elevation 2-4
- Dialogs: elevation 24
- App Bar: elevation 0

### 9.3 Sistema de Navegación

```
SplashScreen (Auto)
       ↓
   LoginScreen
       ↓
   (Registro) → RegistroScreen
       ↓
   HomeScreen (BottomNavigationBar)
       ├─ Tab 1: ComprasScreen
       │    └─ [+] → AgregarCompraScreen
       │               └─ [📷] → ScannerScreen
       ├─ Tab 2: EstadisticasScreen
       └─ Tab 3: PerfilScreen
```

---

## 10. EMPAQUETADO Y DISTRIBUCIÓN

### 10.1 Tipo de Empaquetado

**Android:** APK (Android Package Kit) / AAB (Android App Bundle)

**Comando de generación:**

```bash
# APK (Debug)
flutter build apk --debug

# APK (Release)
flutter build apk --release

# AAB (Release - para Google Play)
flutter build appbundle --release
```

**Ubicación de salida:**
- APK: `build/app/outputs/flutter-apk/app-release.apk`
- AAB: `build/app/outputs/bundle/release/app-release.aab`

### 10.2 Configuración de Versiones

**pubspec.yaml:**
```yaml
version: 1.0.0+1
```

- **1.0.0:** Version name (semántico: MAJOR.MINOR.PATCH)
- **+1:** Version code (build number, incrementa cada release)

**android/app/build.gradle.kts:**
```kotlin
defaultConfig {
    applicationId = "com.example.ecoconsumo"
    minSdk = 21  // Android 5.0+
    targetSdk = 34  // Android 14
    versionCode = 1
    versionName = "1.0.0"
}
```

### 10.3 Firma de la Aplicación

**Para producción (Google Play):**

1. Generar keystore:
```bash
keytool -genkey -v -keystore ~/upload-keystore.jks \
  -keyalg RSA -keysize 2048 -validity 10000 \
  -alias upload
```

2. Configurar `android/key.properties`:
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=upload
storeFile=<path-to-keystore>
```

3. Modificar `android/app/build.gradle.kts` para usar keystore en release

### 10.4 Plataforma de Distribución

**Plataforma Principal:** Google Play Store

**Requisitos Google Play:**
- Cuenta de desarrollador ($25 USD único pago)
- Aplicación firmada con AAB
- Íconos: 512x512px (high-res) + adaptive icon
- Screenshots: Mínimo 2, máximo 8 (16:9 ratio)
- Política de privacidad (URL)
- Descripción de la app (4000 caracteres)
- Clasificación de contenido

**Categoría sugerida:** Lifestyle / Productividad

**Clasificación:** Todos los públicos (PEGI 3+)

### 10.5 Canales de Distribución

| Canal | Tipo | Costo | Alcance |
|-------|------|-------|---------|
| **Google Play Store** | Oficial | $25 (una vez) | Global |
| APK Directo | Alternativo | Gratis | Manual |
| Firebase App Distribution | Beta testing | Gratis | Testers |
| GitHub Releases | Open Source | Gratis | Desarrolladores |

### 10.6 Herramientas de Despliegue

**CI/CD (Futuro):**

```yaml
# .github/workflows/deploy.yml
name: Deploy to Google Play
on:
  push:
    tags:
      - 'v*'
jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test
      - run: flutter build appbundle --release
      - name: Upload to Play Store
        uses: r0adkll/upload-google-play@v1
```

**Herramientas locales:**
- **Flutter CLI:** Compilación y generación de APK/AAB
- **Android Studio:** Firma y empaquetado
- **Fastlane:** Automatización de despliegue (opcional)

### 10.7 Checklist Pre-Lanzamiento

- [ ] Cambiar `debugShowCheckedModeBanner: false`
- [ ] Verificar permisos en AndroidManifest.xml
- [ ] Generar íconos de launcher (todos los tamaños)
- [ ] Crear screenshots en diferentes dispositivos
- [ ] Probar en múltiples versiones de Android (API 21-34)
- [ ] Verificar que no haya datos hardcodeados
- [ ] Configurar ProGuard para ofuscación de código
- [ ] Optimizar imágenes y assets
- [ ] Probar flujo completo sin errores
- [ ] Redactar descripción de Google Play
- [ ] Crear política de privacidad

### 10.8 Requisitos y Políticas de Plataforma

**Google Play - Requisitos técnicos:**

1. **API Level:**
   - Mínimo: 21 (Android 5.0)
   - Target: 34 (Android 14)

2. **Permisos:**
   - Declarar todos los permisos usados
   - Justificar permisos sensibles (CAMERA)

3. **Seguridad:**
   - Sin vulnerabilidades conocidas
   - HTTPS para todas las conexiones de red

4. **Rendimiento:**
   - Tiempo de inicio < 5 segundos
   - Sin memory leaks
   - Tamaño APK < 150 MB (EcoConsumo: ~30 MB)

**Google Play - Políticas de contenido:**

- ✅ No contiene contenido para adultos
- ✅ No recopila datos de menores sin consentimiento parental
- ✅ Política de privacidad disponible (requerida por uso de CAMERA e INTERNET)
- ✅ No contiene malware o código malicioso
- ✅ No hace afirmaciones de salud sin fundamento

**Política de Privacidad (Resumen):**

```
ECOCONSUMO - Política de Privacidad

Datos recopilados:
- Email y nombre (registro de usuario)
- Historial de compras (almacenado localmente)

Permisos solicitados:
- CÁMARA: Solo para escanear códigos de barras de productos
- INTERNET: Solo para consultar información de productos en Open Food Facts

Los datos NO son compartidos con terceros.
Los datos son almacenados localmente en el dispositivo.

API externa utilizada:
- Open Food Facts (https://world.openfoodfacts.org)
  Consulta de información pública de productos.
```

---

## 📊 RESUMEN DE CUMPLIMIENTO

### Checklist de Requisitos del Proyecto

| Requisito | Estado | Ubicación |
|-----------|--------|-----------|
| Diagrama de clases | ✅ | Sección 1 |
| Modelo de datos | ✅ | Sección 2 |
| Selección de sensores | ✅ | Sección 4 |
| Recursos multimedia | ✅ | Sección 6 |
| Librerías y toolkits | ✅ | Sección 7 |
| Mecanismos de seguridad | ✅ | Sección 8 |
| Prototipado UI | ✅ | Sección 9 |
| Arquitectura software | ✅ | Sección 3 |
| Empaquetado | ✅ | Sección 10.1 |
| Plataforma distribución | ✅ | Sección 10.4 |
| Canales distribución | ✅ | Sección 10.5 |
| Herramientas despliegue | ✅ | Sección 10.6 |

---

## 📞 CONTACTO

**Desarrollador:** DarkW  
**Proyecto:** EcoConsumo - Consumo Consciente  
**Versión:** 1.0.0  
**Framework:** Flutter 3.24.5  
**Licencia:** MIT  

---

*Documento generado el 21 de noviembre de 2025*
