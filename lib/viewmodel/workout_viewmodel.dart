import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../audio/sound_manager.dart';
import '../model/workout_config.dart';
import '../timer/timer_manager.dart';
import '../timer/workout_state.dart';

class WorkoutRunState {
  final WorkoutPhase phase;
  final int currentSeries;
  final int totalSeries;
  final int secondsRemaining;
  final int currentPhaseTotal;
  final int elapsedTotal;

  const WorkoutRunState({
    this.phase = WorkoutPhase.idle,
    this.currentSeries = 1,
    this.totalSeries = 1,
    this.secondsRemaining = 0,
    this.currentPhaseTotal = 0,
    this.elapsedTotal = 0,
  });

  WorkoutRunState copyWith({
    WorkoutPhase? phase,
    int? currentSeries,
    int? totalSeries,
    int? secondsRemaining,
    int? currentPhaseTotal,
    int? elapsedTotal,
  }) =>
      WorkoutRunState(
        phase: phase ?? this.phase,
        currentSeries: currentSeries ?? this.currentSeries,
        totalSeries: totalSeries ?? this.totalSeries,
        secondsRemaining: secondsRemaining ?? this.secondsRemaining,
        currentPhaseTotal: currentPhaseTotal ?? this.currentPhaseTotal,
        elapsedTotal: elapsedTotal ?? this.elapsedTotal,
      );

  String get formattedTime {
    if (phase == WorkoutPhase.preparing) return '$secondsRemaining';
    final m = secondsRemaining ~/ 60;
    final s = secondsRemaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  double get progress {
    if (currentPhaseTotal == 0) return 0;
    return 1 - (secondsRemaining / currentPhaseTotal);
  }

  bool get isPreparing => phase == WorkoutPhase.preparing;
  bool get isPaused => phase == WorkoutPhase.paused;
  bool get isFinished => phase == WorkoutPhase.finished;
}

class WorkoutNotifier extends StateNotifier<WorkoutRunState> {
  final TimerManager _timer = TimerManager();
  final SoundManager _sound = SoundManager();
  void Function(int totalSeconds)? onFinished;

  WorkoutPhase _prevPhase = WorkoutPhase.idle;

  WorkoutNotifier() : super(const WorkoutRunState()) {
    _timer.onTick = (phase, series, remaining, phaseTotal) {
      // entrada a DESCANSO: solo desde exercise (no desde paused para no repetir)
      if (phase == WorkoutPhase.rest &&
          _prevPhase != WorkoutPhase.rest &&
          _prevPhase != WorkoutPhase.paused) {
        _sound.playPausa();
      }

      // 04_start_four: segundo 4 de PREPÁRATE y segundo 4 de DESCANSO
      if (remaining == 4 &&
          (phase == WorkoutPhase.preparing || phase == WorkoutPhase.rest)) {
        _sound.playStartFour();
      }

      _prevPhase = phase;

      state = state.copyWith(
        phase: phase,
        currentSeries: series,
        secondsRemaining: remaining,
        currentPhaseTotal: phaseTotal,
      );
    };

    // 04_start_four al reanudar desde pausa (timer espera 4s antes de continuar)
    _timer.onPauseResume = _sound.playStartFour;

    _timer.onFinished = (totalSeconds) {
      _sound.playComplete();
      state = state.copyWith(
        phase: WorkoutPhase.finished,
        elapsedTotal: totalSeconds,
      );
      onFinished?.call(totalSeconds);
    };
  }

  void start(WorkoutConfig config) {
    _prevPhase = WorkoutPhase.idle;
    state = WorkoutRunState(totalSeries: config.series);
    _timer.start(config);
  }

  void pause() => _timer.pause();
  void resume() => _timer.resume();
  void stop() => _timer.stop();

  @override
  void dispose() {
    _timer.dispose();
    _sound.dispose();
    super.dispose();
  }
}

final workoutProvider = StateNotifierProvider<WorkoutNotifier, WorkoutRunState>(
  (ref) => WorkoutNotifier(),
);
