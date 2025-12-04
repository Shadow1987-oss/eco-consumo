# Changelog - EcoConsumo

Todos los cambios notables en este proyecto serán documentados en este archivo.

El formato está basado en [Keep a Changelog](https://keepachangelog.com/es/1.0.0/),
y este proyecto adhiere a [Semantic Versioning](https://semver.org/lang/es/).

## [1.0.0] - 2025-11-21

### 🎉 Versión Inicial

#### ✨ Características Añadidas

**Autenticación y Usuarios**
- Sistema completo de registro de usuarios
- Inicio de sesión con email y contraseña
- Hash seguro de contraseñas usando SHA-256
- Persistencia de sesión local
- Pantalla de bienvenida (splash screen)

**Gestión de Compras**
- Registrar compras con detalles completos (producto, categoría, precio, notas)
- Clasificación de compras como necesarias o innecesarias
- Visualización de historial de compras
- Eliminación de compras
- 9 categorías predefinidas:
  - Alimentos
  - Ropa
  - Electrónica
  - Hogar
  - Transporte
  - Entretenimiento
  - Salud
  - Educación
  - Otro

**Sistema de Gamificación**
- Sistema de puntos por compras
  - +10 puntos por compras necesarias
  - -5 puntos por compras innecesarias
- Sistema de niveles (1 nivel cada 100 puntos)
- 5 logros desbloqueables:
  - 🎯 Primer Paso (0 pts)
  - 🌱 Comprador Consciente (50 pts)
  - ⚡ Eco Warrior (100 pts)
  - 💰 Maestro del Ahorro (150 pts)
  - 🌍 Guardián del Planeta (250 pts)
- Barra de progreso visual al siguiente nivel

**Estadísticas y Análisis**
- Visualización de gastos totales por mes
- Gráfico de pastel con distribución por categoría
- Porcentaje de compras necesarias vs innecesarias
- Contador total de compras
- Navegación entre meses
- Leyenda interactiva de categorías con montos

**Interfaz de Usuario**
- Diseño Material Design 3
- Tema verde ecológico
- Navegación por pestañas (Bottom Navigation)
- Pantallas responsive
- Iconografía coherente
- Animaciones suaves

**Perfil de Usuario**
- Visualización de información personal
- Avatar con inicial del nombre
- Estadísticas de nivel y puntos
- Lista de logros con estado
- Función de cerrar sesión

#### 🔧 Técnicas

**Arquitectura**
- Patrón Provider para gestión de estado
- Separación de capas (UI, Provider, Service, Data)
- Base de datos SQLite local
- Singleton pattern para DatabaseService

**Dependencias**
- flutter: SDK
- provider: ^6.1.5+1 (gestión de estado)
- sqflite: ^2.4.2 (base de datos)
- path: ^1.9.1 (rutas de archivos)
- fl_chart: ^1.1.1 (gráficos)
- shared_preferences: ^2.5.3 (persistencia)
- intl: ^0.20.2 (internacionalización)
- crypto: ^3.0.7 (hash de contraseñas)
- cupertino_icons: ^1.0.8 (iconos iOS)

**Base de Datos**
- 2 tablas: usuarios y compras
- Relaciones con foreign keys
- Cascade delete
- Queries optimizadas

**Seguridad**
- Contraseñas hasheadas (nunca en texto plano)
- Validaciones de formularios
- Datos almacenados localmente
- Sin conexión a internet requerida

#### 📚 Documentación

- README.md completo con características y setup
- GUIA_USO.md con instrucciones detalladas
- DESARROLLO.md con documentación técnica
- CHANGELOG.md para versiones
- Comentarios en código
- Estructura de proyecto clara

#### 🎨 UI/UX

**Colores**
- Principal: Verde (#4CAF50)
- Acentos: Verde oscuro, Naranja
- Fondo: Blanco, Grises claros

**Tipografía**
- Default Material Design
- Tamaños consistentes
- Jerarquía clara

**Componentes**
- Cards elevadas con sombras
- Botones con estados
- TextFields con validaciones
- Diálogos de confirmación
- SnackBars para feedback
- CircularProgressIndicator para loading

#### 🌐 Plataformas Soportadas

- ✅ Android
- ✅ iOS
- ✅ Web (experimental)
- ✅ Windows (experimental)
- ✅ macOS (experimental)
- ✅ Linux (experimental)

### 📋 Estructura del Proyecto

```
lib/
├── main.dart
├── models/
│   ├── usuario.dart
│   ├── compra.dart
│   └── logro.dart
├── providers/
│   ├── auth_provider.dart
│   └── compras_provider.dart
├── screens/
│   ├── login_screen.dart
│   ├── registro_screen.dart
│   ├── home_screen.dart
│   ├── compras_screen.dart
│   ├── agregar_compra_screen.dart
│   ├── estadisticas_screen.dart
│   └── perfil_screen.dart
└── services/
    ├── database_service.dart
    └── auth_service.dart
```

### 🔒 Seguridad

- Implementación de hash SHA-256 para contraseñas
- Validaciones en formularios
- Sanitización de inputs
- Base de datos local segura

### ⚡ Performance

- Queries optimizadas en SQLite
- Provider para gestión eficiente de estado
- Lazy loading de datos
- Minimal rebuilds con Consumer

---

## [Futuro] - Próximas Versiones

### 🚀 Planificado para v1.1.0

**Características Nuevas**
- [ ] Exportar estadísticas a PDF
- [ ] Establecer presupuestos mensuales
- [ ] Notificaciones de recordatorio
- [ ] Modo oscuro
- [ ] Múltiples perfiles de usuario

**Mejoras**
- [ ] Gráficos de tendencia temporal
- [ ] Más categorías personalizables
- [ ] Búsqueda y filtrado avanzado
- [ ] Estadísticas anuales

**Optimizaciones**
- [ ] Índices en base de datos
- [ ] Paginación en listas largas
- [ ] Caché de imágenes
- [ ] Mejora de performance

### 🌟 Planificado para v2.0.0

**Características Avanzadas**
- [ ] Sincronización en la nube
- [ ] Compartir logros en redes sociales
- [ ] Desafíos semanales/mensuales
- [ ] Comparación con otros usuarios (anónimo)
- [ ] Widget para pantalla de inicio
- [ ] Integración con wearables

**Social**
- [ ] Grupos de ahorro
- [ ] Rankings públicos
- [ ] Sistema de amigos
- [ ] Chat de consejos

**AI/ML**
- [ ] Predicción de gastos
- [ ] Recomendaciones personalizadas
- [ ] Detección de patrones
- [ ] Sugerencias de ahorro

---

## Formato de Versiones

### Tipos de Cambios
- **✨ Añadido**: Para características nuevas
- **🔧 Cambiado**: Para cambios en funcionalidad existente
- **⚠️ Deprecado**: Para características que serán removidas
- **🗑️ Eliminado**: Para características eliminadas
- **🐛 Corregido**: Para bugs corregidos
- **🔒 Seguridad**: Para vulnerabilidades corregidas

### Versionado Semántico
Dado un número de versión MAYOR.MENOR.PARCHE:

1. **MAYOR**: Cambios incompatibles en la API
2. **MENOR**: Funcionalidad añadida de manera compatible
3. **PARCHE**: Correcciones de bugs compatibles

---

## Contribuciones

Las contribuciones son bienvenidas. Por favor revisa las issues abiertas o crea una nueva para discutir cambios mayores.

## Licencia

Este proyecto está bajo la Licencia MIT - ver el archivo [LICENSE](LICENSE) para detalles.

---

Última actualización: 21 de noviembre de 2025
