# ROADMAP.md — App de Rutinas de Ejercicio

## 📱 Proyecto

### Nombre Tentativo

FitTimer

---

## 🎯 Objetivo

Crear una aplicación móvil minimalista para ejecutar rutinas de ejercicio utilizando:

* Cronómetros
* Series automáticas
* Descansos automáticos
* Sonidos de alerta
* Letras grandes
* Flujo rápido
* Sin base de datos

La aplicación debe abrir rápido y ser fácil de usar durante entrenamientos.

---

## ✅ Stack Tecnológico

| Área         | Tecnología   |
| ------------ | ------------ |
| Lenguaje     | Dart         |
| UI           | Flutter      |
| Arquitectura | MVVM         |
| IDE          | VS Code      |
| Audio        | audioplayers |
| Temporizador | dart:async   |
| Navegación   | go_router    |
| Estado       | Riverpod     |

---

## 🧠 Filosofía de la App

La aplicación debe sentirse:

* rápida
* limpia
* minimalista
* fácil de usar
* visualmente clara
* usable mientras entrenas

---

## 📦 Funcionalidades MVP

### Primera versión

**Debe permitir:**

* Configurar tiempo de ejercicio
* Configurar tiempo de descanso
* Configurar series
* Ejecutar cronómetro
* Pausar rutina
* Reanudar rutina
* Finalizar rutina
* Reproducir sonidos
* Mostrar tiempo restante grande
* Cambiar automáticamente entre estados

---

## 🔊 Sonidos Actuales del Proyecto

### Archivos proporcionados

| Uso               | Archivo                                             |
| ----------------- | --------------------------------------------------- |
| Inicio ejercicio  | universfield-new-notification-036-485897.mp3        |
| Fin ejercicio     | freesound_community-alert-sound-87478.mp3           |
| Inicio descanso   | universfield-positive-notification-alert-351299.mp3 |
| Rutina completada | universfield-level-up-07-383747.mp3                 |

---

## 📂 Ubicación de Sonidos

Todos los sonidos deben ir en:

```text
assets/sounds/
```

Ejemplo:

```text
assets/sounds/
├── start_exercise.mp3
├── finish_exercise.mp3
├── rest_start.mp3
└── workout_complete.mp3
```

---

## 🧩 Pantallas del Proyecto

### 1️⃣ HomeScreen

Pantalla principal. Acceso rápido.

* Nombre de app
* Botón iniciar
* Botón configuración

---

### 2️⃣ ConfigureScreen

Pantalla para configurar la rutina.

| Campo            | Tipo   |
| ---------------- | ------ |
| Nombre ejercicio | Texto  |
| Tiempo ejercicio | Número |
| Tiempo descanso  | Número |
| Series           | Número |

**Botones:** Guardar / Iniciar rutina

---

### 3️⃣ WorkoutScreen

Pantalla principal del entrenamiento.

**Muestra:** nombre ejercicio, estado actual, tiempo restante enorme, serie actual, indicador de progreso.

**Estados:** EJERCICIO / DESCANSO / PAUSA / FINALIZADO

**Botones:** Pausar / Reanudar / Finalizar

---

### 4️⃣ FinishScreen

Pantalla final. Muestra rutina completada, tiempo total y opción de reiniciar.

---

## ⏱️ Flujo Interno

```text
Serie 1
↓
Ejercicio 30s
↓
Descanso 10s
↓
Serie 2
↓
Ejercicio 30s
↓
Descanso 10s
↓
Serie 3
↓
Fin
```

---

## 🧠 Estados Internos

La aplicación debe trabajar con estados.

```text
IDLE
PREPARING
EXERCISE
REST
PAUSED
FINISHED
```

---

## 🧱 Arquitectura

### MVVM con Riverpod

Separar:

| Capa         | Responsabilidad    |
| ------------ | ------------------ |
| UI           | Pantallas/Widgets  |
| ViewModel    | StateNotifier      |
| TimerManager | Cronómetro         |
| SoundManager | Sonidos            |
| Model        | Datos simples      |

---

## 🧮 Modelo Principal

### WorkoutConfig

```dart
class WorkoutConfig {
  final String exerciseName;
  final int exerciseSeconds;
  final int restSeconds;
  final int series;

  const WorkoutConfig({
    required this.exerciseName,
    required this.exerciseSeconds,
    required this.restSeconds,
    required this.series,
  });
}
```

---

## 🔥 Timer Engine

Debe controlar:

* Segundos
* Estados
* Series
* Descansos
* Eventos
* Pausa
* Reanudación

Implementado con `dart:async` — `Timer.periodic`

---

## 🔊 Sistema de Audio

### Paquete

```text
audioplayers: ^6.0.0
```

Porque:

* es rápido
* ideal para sonidos cortos
* bajo consumo
* perfecto para timers
* compatible Android e iOS

---

## 🎨 Diseño Recomendado

### Estilo visual

* Fondo oscuro
* Alto contraste
* Tipografía grande
* Botones grandes
* Diseño centrado
* Espaciado amplio

---

## 📏 Tamaños Recomendados

| Elemento   | Tamaño     |
| ---------- | ---------- |
| Cronómetro | Muy grande |
| Botones    | Grandes    |
| Textos     | Claros     |
| Márgenes   | Amplios    |

---

## ⚡ Optimización Importante

### Mantener pantalla encendida

Durante la rutina, usar el paquete `wakelock_plus`:

```dart
WakelockPlus.enable();
WakelockPlus.disable();
```

Muy importante para entrenamientos.

---

## 🚀 Roadmap de Desarrollo

### 🔹 FASE 1 — Setup del Proyecto

* Crear proyecto Flutter
* Configurar dependencias (go_router, riverpod, audioplayers, wakelock_plus)
* Configurar tema oscuro
* Configurar assets/sounds/

**Resultado:** App abre correctamente con tema oscuro.

---

### 🔹 FASE 2 — UI Base

* HomeScreen
* ConfigureScreen
* WorkoutScreen
* FinishScreen

**Resultado:** Flujo visual funcional con navegación entre pantallas.

---

### 🔹 FASE 3 — Timer Engine

* Cuenta regresiva
* Series automáticas
* Descansos automáticos
* Estados
* Eventos

**Resultado:** Rutina completamente funcional.

---

### 🔹 FASE 4 — Sonidos

* Inicio ejercicio
* Fin ejercicio
* Inicio descanso
* Fin rutina

**Resultado:** Experiencia más dinámica.

---

### 🔹 FASE 5 — Pulido Visual

* Animaciones simples
* Mejorar tipografía
* Ajustar espaciado
* Optimizar UX

**Resultado:** App limpia y profesional.

---

## ⚠️ Errores a Evitar

### ❌ No usar múltiples timers

Debe existir:

* un único timer central

### ❌ No mezclar lógica en pantallas

Toda la lógica:

* ViewModel (StateNotifier)
* Managers

### ❌ No usar interfaces complejas

La app debe ser:

* rápida
* clara
* minimalista

---

## 📂 Estructura Recomendada del Proyecto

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
│   ├── widgets/
│   │   ├── timer_text.dart
│   │   ├── control_buttons.dart
│   │   └── progress_indicator.dart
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
└── sounds/
    ├── start_exercise.mp3
    ├── finish_exercise.mp3
    ├── rest_start.mp3
    └── workout_complete.mp3
```

---

## 🏁 Cómo Iniciar el Proyecto

### 1️⃣ Crear Proyecto

```bash
flutter create fittimer
cd fittimer
```

### 2️⃣ Configurar pubspec.yaml

Agregar dependencias:

```yaml
dependencies:
  flutter:
    sdk: flutter
  go_router: ^14.0.0
  flutter_riverpod: ^2.5.0
  audioplayers: ^6.0.0
  wakelock_plus: ^1.2.0
```

Declarar assets:

```yaml
flutter:
  assets:
    - assets/sounds/
```

### 3️⃣ Crear Carpetas

```bash
mkdir -p lib/navigation lib/ui/screens lib/ui/widgets lib/ui/theme
mkdir -p lib/viewmodel lib/timer lib/audio lib/model
mkdir -p assets/sounds
```

### 4️⃣ Agregar Sonidos

Copiar sonidos a:

```text
assets/sounds/
```

### 5️⃣ Crear Navegación

Con `go_router`, primera pantalla:

```text
HomeScreen      → /
ConfigureScreen → /configure
WorkoutScreen   → /workout
FinishScreen    → /finish
```

### 6️⃣ Crear TimerManager

Responsable de:

* iniciar timer (`Timer.periodic`)
* pausar
* reanudar
* cambiar estados
* controlar series

### 7️⃣ Crear WorkoutViewModel

Responsable de:

* manejar estado global con `StateNotifier`
* conectar UI con timer
* emitir eventos

### 8️⃣ Crear WorkoutScreen

Mostrar:

* tiempo grande
* estado actual
* botones
* serie actual

### 9️⃣ Integrar Sonidos

Usar `AudioPlayer()` para reproducir sonidos según eventos.

---

## ✅ Resultado Esperado

Una aplicación:

* rápida
* minimalista
* fácil de usar
* visualmente clara
* perfecta para entrenamientos
* fluida incluso en teléfonos simples

---

## 🚀 Posibles Mejoras Futuras

### Nivel 2

* Rutinas múltiples
* Guardar configuraciones
* Vibración
* Cuenta regresiva visual
* Temas personalizados

### Nivel 3

* Integración smartwatch
* Estadísticas
* Voz
* Firebase
* Historial
* Exportar rutinas

---

## 📌 Prioridad Máxima

En este orden:

1. Timer estable
2. Cambio correcto entre estados
3. UI clara
4. Sonidos
5. Animaciones

Primero:

> hacer que funcione perfecto.
