# 🌱 ECOCONSUMO
## Aplicación Móvil para Consumo Consciente

---

## 📌 OBJETIVO DEL PROYECTO

**Desarrollar una aplicación móvil multiplataforma** que ayude a los usuarios a:

- ✅ Registrar y categorizar sus compras diarias
- ✅ Distinguir entre compras necesarias e innecesarias
- ✅ Visualizar estadísticas de consumo
- ✅ Fomentar hábitos de consumo responsable mediante gamificación
- ✅ Obtener información de productos mediante escaneo de código de barras

---

## 🎯 JUSTIFICACIÓN

### Problema Identificado

- 🛒 **Consumismo excesivo**: Compras impulsivas sin planificación
- 💰 **Falta de control financiero**: Desconocimiento del gasto mensual
- 🌍 **Impacto ambiental**: Compras innecesarias generan residuos
- 📊 **Sin herramientas de seguimiento**: No hay apps que combinen finanzas + sostenibilidad + gamificación

### Solución Propuesta

**EcoConsumo** es una app que:
- Registra cada compra de forma sencilla
- Clasifica automáticamente el gasto por categorías
- Motiva mediante puntos y logros
- Proporciona datos para tomar mejores decisiones de consumo
- Integra tecnologías modernas (cámara, APIs)

---

## 🚀 NOMBRE DE LA APP

# 🌱 **ECOCONSUMO**

**Eco** = Ecológico + Económico  
**Consumo** = Hábitos de compra

**Tagline:** *"Compra con conciencia, vive mejor"*

---

## 📱 FUNCIONES DE LA APLICACIÓN

### 1. 👤 Autenticación de Usuarios
- Registro con nombre, email y contraseña
- Inicio de sesión seguro (contraseñas hasheadas SHA-256)
- Sesión persistente (no requiere login cada vez)

### 2. 🛍️ Registro de Compras
- **Modo Manual**: Ingresar producto, categoría, precio, notas
- **Modo Escáner**: 📷 Escanear código de barras con la cámara
- **Integración API**: Obtener información automática del producto
- Clasificación: Necesaria (+10 puntos) o Innecesaria (-5 puntos)

### 3. 📊 Estadísticas y Análisis
- Total gastado en el mes
- Número de compras realizadas
- Gráfica de pastel por categorías
- Porcentaje de compras necesarias vs innecesarias
- Distribución de gastos

### 4. 🎮 Sistema de Gamificación
- **Puntos**: +10 por compra necesaria, -5 por innecesaria
- **Niveles**: Progresión basada en puntos (Nivel = puntos/100)
- **Logros desbloqueables**:
  - 🎯 Primera Compra
  - 🔟 Comprador Activo (10 compras)
  - 🌿 Eco Warrior (80% compras necesarias)
  - 🏅 Experto (50 compras)
  - 💯 Mes Perfecto (30 días consecutivos)

### 5. 📷 Escaneo de Códigos de Barras
- Detección automática de códigos EAN, UPC, QR
- Control de flash/linterna
- Cambio entre cámara frontal/trasera
- Búsqueda en base de datos Open Food Facts

### 6. 🌐 Integración con API Externa
- **API**: Open Food Facts (base de datos mundial de productos)
- **Datos obtenidos**:
  - Nombre del producto
  - Marca
  - Categoría
  - Información nutricional
  - Etiquetas ecológicas (organic, bio, fair trade)
  - Cálculo de huella de carbono

### 7. 💾 Base de Datos Local
- SQLite para almacenamiento persistente
- Operaciones CRUD completas (Create, Read, Update, Delete)
- Relación Usuario → Compras (1 a muchos)

### 8. 👤 Perfil de Usuario
- Visualización de nivel y puntos
- Barra de progreso al siguiente nivel
- Lista de logros desbloqueados
- Progreso de logros bloqueados
- Opción de cerrar sesión

---

## 🛠️ TECNOLOGÍAS IMPLEMENTADAS

### Framework y Lenguaje
- **Flutter 3.24.5**: Framework multiplataforma
- **Dart 3.5.4**: Lenguaje de programación

### Integración de Hardware
- **📷 Cámara**: Escaneo de códigos de barras
  - Librería: `mobile_scanner ^3.5.7`
  - Formatos: EAN-13, UPC-A, QR Code, Code 128

### APIs Externas
- **🌐 Open Food Facts API**
  - URL: https://world.openfoodfacts.org/api/v2
  - Información de productos alimenticios
  - Base de datos colaborativa mundial

### Base de Datos
- **SQLite**: Base de datos relacional local
  - Librería: `sqflite ^2.3.3+1`
  - Tablas: usuarios, compras

### Librerías Principales
| Librería | Versión | Propósito |
|----------|---------|-----------|
| `provider` | ^6.1.2 | State management |
| `sqflite` | ^2.3.3+1 | Base de datos |
| `http` | ^1.1.0 | Peticiones HTTP |
| `fl_chart` | ^0.68.0 | Gráficas |
| `mobile_scanner` | ^3.5.2 | Escaneo códigos |
| `permission_handler` | ^11.0.1 | Permisos |
| `shared_preferences` | ^2.2.3 | Sesiones |
| `crypto` | ^3.0.3 | Hash SHA-256 |
| `intl` | ^0.19.0 | Localización |

### Seguridad
- **Contraseñas**: Hash SHA-256 (nunca en texto plano)
- **Validación**: Formularios con validación de email, campos requeridos
- **Permisos**: Solo CAMERA e INTERNET (justificados)

### Arquitectura
- **Patrón**: Clean Architecture + MVVM
- **Capas**:
  - Presentation (Screens, Widgets)
  - Business Logic (Providers)
  - Data (Services, Database)

---

## 📊 CAPTURAS DE PANTALLA

### Pantalla de Login
```
┌─────────────────────┐
│   🌱 ECOCONSUMO    │
│                     │
│  📧 Email          │
│  🔒 Contraseña     │
│                     │
│  [INICIAR SESIÓN]  │
└─────────────────────┘
```

### Registro de Compras
```
┌─────────────────────┐
│  📷 ESCANEAR       │
│  CÓDIGO DE BARRAS  │
├─────────────────────┤
│  O ingresa manual: │
│                     │
│  🛍️ Producto       │
│  📂 Categoría      │
│  💰 Precio         │
│  ⦿ Necesaria       │
│  ○ Innecesaria     │
│                     │
│  [GUARDAR]         │
└─────────────────────┘
```

### Estadísticas
```
┌─────────────────────┐
│  💰 Total: $1,234  │
│  🛒 Compras: 15    │
│                     │
│   [GRÁFICA 🥧]     │
│                     │
│  🍎 Alimentos 40%  │
│  👕 Ropa 25%       │
│  🏠 Hogar 20%      │
└─────────────────────┘
```

### Perfil y Logros
```
┌─────────────────────┐
│  👤 Juan Pérez     │
│  🎮 Nivel 5        │
│  ⭐ 450/500 pts    │
│  [████████░░] 90%  │
│                     │
│  🏆 LOGROS:        │
│  ✅ Primera Compra │
│  ✅ 10 Compras     │
│  ✅ Eco Warrior    │
│  ⬜ 50 Compras     │
└─────────────────────┘
```

---

## 🎨 DISEÑO UI/UX

### Paleta de Colores
- **Verde primario** (#4CAF50): Acciones positivas
- **Verde oscuro** (#2E7D32): Títulos
- **Naranja** (#FF9800): Advertencias
- **Blanco/Gris**: Fondos y textos

### Principios de Diseño
- ✅ Minimalismo y claridad
- ✅ Material Design 3
- ✅ Iconografía universal (emojis + Material Icons)
- ✅ Feedback visual inmediato
- ✅ Navegación intuitiva con bottom tabs

---

## 📈 RESULTADOS Y LOGROS

### Funcionalidades Implementadas ✅
- [x] Sistema de autenticación completo
- [x] CRUD de compras
- [x] Base de datos SQLite
- [x] Integración con cámara
- [x] API Open Food Facts
- [x] Gráficas interactivas
- [x] Sistema de gamificación
- [x] 7 pantallas funcionales
- [x] Documentación técnica completa

### Métricas Técnicas
- **Líneas de código**: ~2,500
- **Pantallas**: 7
- **Modelos**: 3 (Usuario, Compra, Logro)
- **Servicios**: 3 (Database, Auth, API)
- **Providers**: 2 (Auth, Compras)
- **Librerías externas**: 9

---

## 💡 CONCLUSIONES

### Aprendizajes Clave

1. **Integración Multiplataforma**: Flutter permite crear apps para Android, iOS y Web con un solo código
2. **Estado y Arquitectura**: Provider + Clean Architecture facilita el mantenimiento
3. **APIs Externas**: Open Food Facts proporciona datos valiosos para enriquecer la experiencia
4. **Gamificación**: Los puntos y logros aumentan el engagement del usuario
5. **Hardware Mobile**: El acceso a cámara mejora significativamente la UX

### Desafíos Superados

- ✅ Compatibilidad de versiones de paquetes con Dart 3.5.4
- ✅ Integración de scanner de códigos de barras
- ✅ Diseño de base de datos relacional
- ✅ Gestión de estado reactivo con Provider
- ✅ Cálculo de huella de carbono por categoría

### Impacto Esperado

**Para el Usuario:**
- 💰 Mayor control de gastos mensuales
- 🌍 Conciencia sobre el impacto ambiental de sus compras
- 🎯 Motivación para comprar de forma más consciente
- 📊 Datos visuales para mejorar hábitos

**Para la Sociedad:**
- Reducción de consumismo innecesario
- Promoción de productos ecológicos
- Educación sobre huella de carbono
- Contribución a consumo sostenible

---

## 🚀 EXPECTATIVAS DEL PROYECTO A FUTURO

### Versión 2.0 - Próximas Funcionalidades

#### 🔔 Notificaciones Inteligentes
- Recordatorios de compras pendientes
- Alertas de gastos excesivos
- Felicitaciones por logros desbloqueados

#### 🤝 Funciones Sociales
- Compartir logros en redes sociales
- Ranking de usuarios más eco-conscientes
- Desafíos mensuales comunitarios

#### 🌍 Expansión de Datos
- Integración con más APIs de productos
- Base de datos de tiendas sostenibles cercanas (GPS)
- Calculadora de huella de carbono mejorada
- Sugerencias de alternativas ecológicas

#### 💳 Integración Financiera
- Sincronización con bancos (Open Banking)
- Importación automática de compras
- Presupuestos por categoría
- Exportación a Excel/PDF

#### 🤖 Inteligencia Artificial
- Predicción de gastos mensuales
- Recomendaciones personalizadas
- Detección de patrones de consumo
- Chatbot asistente

#### 📱 Multiplataforma
- App para iOS (App Store)
- Versión web progresiva (PWA)
- Wearables (Apple Watch, Wear OS)

#### 🌐 Internacionalización
- Soporte para múltiples idiomas
- Conversión de monedas
- Adaptación cultural

### Roadmap 2026-2027

**Q1 2026:**
- Lanzamiento en Google Play Store
- Marketing inicial (redes sociales)
- Recolección de feedback de usuarios

**Q2 2026:**
- Implementación de notificaciones
- Sistema de ranking social
- Versión iOS

**Q3 2026:**
- Integración con GPS para tiendas
- Integración bancaria
- 10,000 usuarios activos

**Q4 2026:**
- IA para predicciones
- Versión web completa
- Monetización (premium features)

**2027:**
- Expansión internacional
- Alianzas con marcas ecológicas
- 100,000 usuarios activos

### Modelo de Negocio

**Freemium:**
- ✅ **Gratuito**: Funciones básicas (CRUD, estadísticas, logros)
- 💎 **Premium** ($2.99/mes):
  - Estadísticas avanzadas
  - Exportación de reportes
  - Sin anuncios
  - Integración bancaria
  - Predicciones IA

**Alianzas:**
- Marcas ecológicas pagan por aparecer en recomendaciones
- Programas de afiliados con tiendas sostenibles

---

## 📞 INFORMACIÓN DEL PROYECTO

**Nombre:** EcoConsumo  
**Versión:** 1.0.0  
**Desarrollador:** DarkW  
**Framework:** Flutter 3.24.5  
**Plataforma:** Android (Google Play)  
**Fecha:** 21 de noviembre de 2025  
**Licencia:** MIT  

### Repositorio
- **GitHub**: [Pendiente de subir]
- **Documentación**: Incluida en el repositorio

### Contacto
- Email: [Tu email]
- LinkedIn: [Tu perfil]
- GitHub: [Tu usuario]

---

## 🙏 AGRADECIMIENTOS

- **Open Food Facts**: Por proporcionar API gratuita de productos
- **Flutter Community**: Por las librerías de código abierto
- **Material Design**: Por las guías de diseño UI/UX

---

# 🌱 **GRACIAS POR SU ATENCIÓN**

*"El consumo consciente empieza con información, continúa con acción y se consolida con hábitos"*

---

## ❓ PREGUNTAS

¿Dudas o comentarios sobre el proyecto?

---

**FIN DE LA PRESENTACIÓN**
