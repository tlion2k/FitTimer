# SOUNDS.md — Guía de Sonidos FitTimer

Todos los archivos van en: `assets/sounds/`

---

## Archivos de audio activos

| Archivo              | Descripción                       |
| -------------------- | --------------------------------- |
| `04_start_four.mp3`  | Señal de preparación — 4 segundos |
| `02_pausa.mp3`       | Inicio del descanso entre series  |
| `05_complete.mp3`    | Rutina completada                 |

---

## Orden de reproducción en una rutina completa

```text
[Usuario presiona Iniciar rutina]
         │
         ▼
┌─────────────────────────────────────────────────────┐
│  PREPÁRATE  (10 segundos)                           │
│                                                     │
│  Segundo 10 → silencio                              │
│  Segundo  9 → silencio                              │
│  Segundo  8 → silencio                              │
│  Segundo  7 → silencio                              │
│  Segundo  6 → silencio                              │
│  Segundo  5 → silencio                              │
│  Segundo  4 → 🔊 04_start_four.mp3  ← aquí         │
│  Segundo  3 → (audio continúa)                      │
│  Segundo  2 → (audio continúa)                      │
│  Segundo  1 → (audio continúa)                      │
└─────────────────────────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────────────────┐
│  EJERCICIO  (serie 1 ... N)                         │
│  Sin audio al entrar.                               │
│  Cuenta regresiva normal...                         │
└─────────────────────────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────────────────┐
│  DESCANSO                                           │
│                                                     │
│  Al entrar   → 🔊 02_pausa.mp3                      │
│  Último seg4 → 🔊 04_start_four.mp3                 │
│  Último seg3 → (audio continúa)                     │
│  Último seg2 → (audio continúa)                     │
│  Último seg1 → (audio continúa)                     │
└─────────────────────────────────────────────────────┘
         │
         ▼  (repite EJERCICIO + DESCANSO por cada serie)
         │
         ▼
┌─────────────────────────────────────────────────────┐
│  EJERCICIO  (última serie — sin descanso después)   │
│  Cuenta regresiva normal...                         │
└─────────────────────────────────────────────────────┘
         │
         ▼
┌─────────────────────────────────────────────────────┐
│  FINALIZADO                                         │
│                                                     │
│  Al completar → 🔊 05_complete.mp3                  │
└─────────────────────────────────────────────────────┘
```

---

## Lógica de PAUSA / REANUDAR

```text
[Usuario presiona Pausar]
  → Timer se detiene. Sin audio.

[Usuario presiona Reanudar]
  → 🔊 04_start_four.mp3 suena inmediatamente
  → Timer espera 4 segundos
  → Timer continúa desde donde quedó
```

---

## Notas

- `04_start_four.mp3` debe durar **~4 segundos** exactos.
- Si el descanso configurado es menor a 4 segundos, el trigger de `04_start_four` no se activa.
- Para reemplazar un sonido: mismo nombre de archivo, misma carpeta.
