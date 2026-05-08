# FitTimer

App móvil minimalista para ejecutar rutinas de ejercicio con cronómetro, series y sonidos de alerta.

---

## Estado actual — v1.0.0

MVP completo y funcional. APK generado e instalable en Android.

### Funcionalidades implementadas

- Configurar ejercicio, descanso y número de series
- Cuenta regresiva de preparación (10 s) antes de iniciar
- Cronómetro con cambio automático entre ejercicio y descanso
- Pausa y reanudación con retardo de 4 s
- Sonidos en cambios de fase (preparación, descanso, fin de rutina)
- Pantalla de finalización con confeti y tiempo total
- Pantalla encendida durante la rutina (`wakelock_plus`)
- Logo y paleta de colores personalizados
- Ícono de launcher generado para todos los tamaños Android

---

## Stack

| Área         | Tecnología              |
|--------------|-------------------------|
| Lenguaje     | Dart                    |
| UI           | Flutter                 |
| Arquitectura | MVVM                    |
| Estado       | Riverpod (StateNotifier)|
| Navegación   | go_router               |
| Audio        | audioplayers v6         |
| Timer        | dart:async              |
| Animación    | confetti                |

---

## Dependencias (`pubspec.yaml`)

```yaml
dependencies:
  go_router: ^14.0.0
  flutter_riverpod: ^2.6.1
  audioplayers: ^6.4.0
  wakelock_plus: ^1.2.10
  confetti: ^0.7.0

dev_dependencies:
  flutter_lints: ^6.0.0
  flutter_launcher_icons: ^0.14.3
```

---

## Sonidos (`assets/sounds/`)

| Archivo             | Cuándo suena                                                              |
|---------------------|---------------------------------------------------------------------------|
| `04_start_four.mp3` | Segundo 4 de PREPARATE, segundo 4 de DESCANSO, y al reanudar desde pausa  |
| `02_pause.mp3`      | Al entrar a DESCANSO                                                      |
| `05_complete.mp3`   | Al completar la rutina                                                    |

---

## Estructura del proyecto

```text
lib/
├── main.dart
├── navigation/
│   └── app_router.dart
├── ui/
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── configure_screen.dart
│   │   ├── workout_screen.dart
│   │   └── finish_screen.dart
│   └── theme/
│       ├── app_colors.dart
│       ├── app_theme.dart
│       └── app_text_styles.dart
├── viewmodel/
│   └── workout_viewmodel.dart
├── timer/
│   ├── timer_manager.dart
│   └── workout_state.dart
├── audio/
│   └── sound_manager.dart
└── model/
    └── workout_config.dart

assets/
├── images/
│   └── logo.png
└── sounds/
    ├── 02_pause.mp3
    ├── 04_start_four.mp3
    └── 05_complete.mp3
```

---

## Configuración de nombre

| Campo | Archivo |
| ----- | ------- |
| Nombre bajo el icono (label) | `android/app/src/main/AndroidManifest.xml` → `android:label` |
| ID del paquete | `android/app/build.gradle.kts` → `applicationId` |
| Version | `pubspec.yaml` → `version` |

---

## Comandos útiles

```bash
# Correr en modo debug (teléfono conectado)
flutter run

# Generar APK de release
flutter build apk --release

# Instalar directamente en el teléfono conectado
flutter install

# Regenerar íconos de launcher
dart run flutter_launcher_icons
```

El APK generado queda en: `build/app/outputs/flutter-apk/app-release.apk`

---

## Posibles mejoras futuras

Ver [INTEGRATIONS.md](INTEGRATIONS.md) — 15 integraciones clasificadas por complejidad e impacto.
