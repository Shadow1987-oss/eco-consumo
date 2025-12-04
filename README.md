# EcoConsumo 🌱

Una aplicación móvil Flutter para ayudarte a tomar decisiones de consumo más conscientes y sostenibles. Registra tus compras, analiza tus hábitos y gana puntos por consumir responsablemente.

## 📱 Características

### 🛒 Gestión de Compras
- Registra todas tus compras con detalles (producto, categoría, precio, notas)
- Clasifica cada compra como "necesaria" o "innecesaria"
- Visualiza tu historial completo de compras
- Elimina compras registradas por error

### 📊 Estadísticas y Análisis
- Visualiza tus gastos por categoría con gráficos interactivos
- Analiza el porcentaje de compras necesarias vs innecesarias
- Filtra estadísticas por mes
- Revisa tu total gastado mensual

### 🎮 Sistema de Gamificación
- Gana 10 puntos por cada compra necesaria
- Pierde 5 puntos por compras innecesarias
- Sube de nivel cada 100 puntos
- Desbloquea logros especiales:
  - 🎯 Primer Paso: Registra tu primera compra
  - 🌱 Comprador Consciente: 10 compras necesarias (50 pts)
  - ⚡ Eco Warrior: 80% compras necesarias (100 pts)
  - 💰 Maestro del Ahorro: Evita 10 compras innecesarias (150 pts)
  - 🌍 Guardián del Planeta: Alcanza nivel 5 (250 pts)

### 👤 Perfil de Usuario
- Sistema de autenticación seguro con hash de contraseñas
- Visualiza tu nivel y puntos
- Barra de progreso al siguiente nivel
- Seguimiento de logros desbloqueados

## 🛠️ Tecnologías Utilizadas

- **Flutter**: Framework de desarrollo multiplataforma
- **Provider**: Gestión de estado
- **SQLite** (sqflite): Base de datos local
- **fl_chart**: Gráficos y visualizaciones
- **shared_preferences**: Persistencia de sesión
- **crypto**: Hash seguro de contraseñas
- **intl**: Internacionalización y formato de fechas/números

## 📂 Estructura del Proyecto

```
lib/
├── main.dart                    # Punto de entrada de la app
├── models/                      # Modelos de datos
│   ├── usuario.dart
│   ├── compra.dart
│   └── logro.dart
├── providers/                   # Gestión de estado
│   ├── auth_provider.dart
│   └── compras_provider.dart
├── screens/                     # Pantallas de la app
│   ├── login_screen.dart
│   ├── registro_screen.dart
│   ├── home_screen.dart
│   ├── compras_screen.dart
│   ├── agregar_compra_screen.dart
│   ├── estadisticas_screen.dart
│   └── perfil_screen.dart
└── services/                    # Servicios y utilidades
    ├── database_service.dart
    └── auth_service.dart
```

## 🚀 Instalación y Configuración

### Requisitos Previos
- Flutter SDK (3.10.1 o superior)
- Dart SDK
- Android Studio / Xcode (para emuladores)
- VS Code o Android Studio

### Pasos de Instalación

1. **Clonar el repositorio**
```bash
git clone <url-del-repositorio>
cd "Eco Consumo"
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Ejecutar la aplicación**
```bash
# Para Android
flutter run

# Para iOS
flutter run -d ios

# Para web
flutter run -d chrome
```

## 📱 Uso de la Aplicación

1. **Registro e Inicio de Sesión**
   - Crea una cuenta con tu nombre, email y contraseña
   - Inicia sesión con tus credenciales

2. **Registrar Compras**
   - Presiona el botón "+" en la pantalla de compras
   - Completa el formulario con los detalles
   - Marca si la compra fue necesaria o no
   - Gana o pierde puntos según tu decisión

3. **Revisar Estadísticas**
   - Ve a la pestaña "Estadísticas"
   - Cambia entre meses usando las flechas
   - Analiza tus patrones de consumo

4. **Seguir tu Progreso**
   - Visita tu perfil para ver nivel y puntos
   - Revisa los logros disponibles y desbloqueados

## 🎨 Categorías de Compras

- Alimentos
- Ropa
- Electrónica
- Hogar
- Transporte
- Entretenimiento
- Salud
- Educación
- Otro

## 🔐 Seguridad

- Las contraseñas se almacenan con hash SHA-256
- La sesión persiste de forma segura usando shared_preferences
- Los datos se almacenan localmente en SQLite

## 🤝 Contribuciones

Las contribuciones son bienvenidas. Por favor:
1. Haz fork del proyecto
2. Crea una rama para tu característica (`git checkout -b feature/NuevaCaracteristica`)
3. Commit tus cambios (`git commit -m 'Agregar nueva característica'`)
4. Push a la rama (`git push origin feature/NuevaCaracteristica`)
5. Abre un Pull Request

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.

## 👨‍💻 Autor

Desarrollado con 💚 para promover el consumo consciente y sostenible.

## 🌟 Próximas Características

- [ ] Exportar estadísticas a PDF
- [ ] Establecer presupuestos mensuales
- [ ] Notificaciones de recordatorio
- [ ] Modo oscuro
- [ ] Compartir logros en redes sociales
- [ ] Gráficos de tendencia temporal
- [ ] Backup en la nube

---

¿Te gusta el proyecto? ¡Dale una ⭐ en GitHub!