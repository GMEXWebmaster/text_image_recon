# Text Image Recon

Aplicación Flutter para reconocer texto en imágenes usando **ML Kit Text Recognition** (on-device).

## Características

- 📸 Captura y análisis de imágenes desde cámara o galería
- 🤖 Reconocimiento de texto usando ML Kit (completamente on-device, sin internet)
- 🔒 100% privado - todo el procesamiento se hace localmente en tu dispositivo
- 💾 Almacenamiento local de imágenes y resultados usando SQLite
- 🌍 Soporte multiidioma (Español México, Inglés USA)
- 🎨 Tema claro y oscuro configurado globalmente
- 📱 Compatible con Android e iOS
- 🎨 Interfaz moderna y atractiva con tarjetas dinámicas

## Requisitos Previos

- Flutter SDK (versión 3.0.0 o superior)
- Dart SDK
- **NO se requiere API key** - ML Kit funciona completamente offline

## Configuración

**¡No se requiere configuración adicional!** ML Kit Text Recognition funciona completamente en el dispositivo sin necesidad de API keys, conexión a internet o configuración especial.

## Instalación

```bash
# Instalar dependencias
flutter pub get

# Ejecutar en Android
flutter run

# Ejecutar en iOS
flutter run
```

## Estructura del Proyecto

```
lib/
├── config/
│   ├── api_config.dart      # Configuración de API
│   └── theme_config.dart     # Configuración de temas (claro/oscuro)
├── localization/
│   ├── app_localizations.dart
│   ├── app_es_MX.arb         # Traducciones español México
│   └── app_en_US.arb         # Traducciones inglés USA
├── models/
│   └── scan_result.dart      # Modelo de datos para resultados
├── screens/
│   ├── home_screen.dart      # Pantalla principal
│   ├── result_screen.dart    # Pantalla de resultados
│   └── history_screen.dart   # Pantalla de historial
├── services/
│   ├── text_recognition_service.dart   # Servicio de ML Kit Text Recognition (on-device)
│   ├── database_service.dart # Servicio de base de datos SQLite
│   └── storage_service.dart  # Servicio de almacenamiento de imágenes
└── widgets/
    ├── result_card.dart      # Widget de tarjeta de resultado
    └── text_result_card.dart # Widget de tarjeta de texto reconocido
```

## Funcionalidades

### Captura de Imágenes
- Tomar foto desde la cámara
- Seleccionar imagen de la galería

### Reconocimiento de Texto
- Análisis automático usando ML Kit Text Recognition (on-device)
- Funciona completamente offline, sin necesidad de internet
- Procesamiento 100% local y privado
- Visualización del texto reconocido en tarjetas atractivas

### Historial
- Guardado automático de todas las imágenes y resultados
- Visualización del historial completo
- Eliminación de resultados individuales

### Temas
- Tema claro y oscuro
- Configuración global (no por componente)
- Se adapta automáticamente al tema del sistema

### Internacionalización
- Soporte para Español México (es_MX)
- Soporte para Inglés USA (en_US)
- Cambio automático según configuración del dispositivo

## Notas Importantes

- ✅ **Funciona completamente offline** - No requiere conexión a internet
- ✅ **100% privado** - Todo el procesamiento se hace en el dispositivo
- ✅ **No requiere API keys** - ML Kit es gratuito y funciona localmente
- Las imágenes se almacenan localmente en el directorio de documentos de la app
- Los resultados se guardan en una base de datos SQLite local
- ML Kit Text Recognition es parte de Google ML Kit, optimizado para dispositivos móviles

## Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

