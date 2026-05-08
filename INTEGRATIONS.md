# INTEGRATIONS.md — Posibles Integraciones FitTimer

Estado: pendiente de revisión y priorización.

---

## Nivel 1 — Fácil, alto impacto inmediato

| # | Integración | Paquete | Qué agrega |
| - | ----------- | ------- | ---------- |
| 1 | Vibración haptic | `vibration` | Feedback físico en cambios de fase — útil sin audio |
| 2 | Guardar última rutina | `shared_preferences` | Al abrir la app, los campos ya tienen los últimos valores |
| 3 | Rutinas guardadas | `shared_preferences` | Guardar/cargar varias rutinas con nombre |
| 4 | Texto a voz | `flutter_tts` | Anuncia "Ejercicio", "Descanso", "Serie 2 de 3" en voz |
| 5 | Orientación landscape | nativo Flutter | Ver el timer en horizontal — útil en tablet/TV |

---

## Nivel 2 — Complejidad media, valor alto

| # | Integración | Paquete | Qué agrega |
| - | ----------- | ------- | ---------- |
| 6 | Foreground Service | `flutter_foreground_task` | Timer sigue corriendo aunque el usuario minimice la app |
| 7 | Notificación persistente | `flutter_local_notifications` | Muestra el tiempo restante en la barra de notificaciones |
| 8 | Múltiples ejercicios en una rutina | lógica interna | Lista de ejercicios en secuencia con nombre y tiempo propio |
| 9 | Historial de entrenamientos | `hive` o `isar` | Guarda fecha, rutina y tiempo total de cada sesión |
| 10 | Widget de pantalla de inicio | `home_widget` | Botón de inicio rápido directo desde el launcher Android |

---

## Nivel 3 — Más robusto, mayor alcance

| # | Integración | Paquete | Qué agrega |
| - | ----------- | ------- | ---------- |
| 11 | Google Fit / Health Connect | `health` | Registra el entrenamiento en la app de salud del sistema |
| 12 | Compartir resultado | `share_plus` + `screenshot` | Captura la pantalla de fin y la comparte por WhatsApp/IG |
| 13 | Estadísticas y gráficos | `fl_chart` | Historial visual: sesiones por semana, tiempo acumulado |
| 14 | Firebase | `firebase_core` + `firestore` | Sincroniza rutinas entre dispositivos con cuenta de usuario |
| 15 | Wear OS / Smartwatch | `wear` | Controla el timer desde el reloj, ve el tiempo en la muñeca |

---

## Notas técnicas

- Sin persistencia → las rutinas se pierden al cerrar la app (puntos 2 y 3).
- Timer se cancela en background → foreground service es crítico para uso real (punto 6).
- WorkoutConfig tiene solo 1 ejercicio → rutinas múltiples requieren cambiar el modelo a `List<ExerciseConfig>` (punto 8).
