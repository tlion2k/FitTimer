import 'dart:async';
import '../model/workout_config.dart';
import 'workout_state.dart';

class TimerManager {
  static const _prepareSeconds = 10;
  static const _resumeDelaySeconds = 4;

  Timer? _timer;
  WorkoutConfig? _config;

  WorkoutPhase _phase = WorkoutPhase.idle;
  WorkoutPhase? _phaseBeforePause;
  int _currentSeries = 1;
  int _secondsRemaining = 0;
  int _currentPhaseTotal = 0;
  int _elapsedTotal = 0;
  bool _isResumingFromPause = false;

  void Function(WorkoutPhase phase, int series, int remaining, int phaseTotal)? onTick;
  void Function(WorkoutPhase from, WorkoutPhase to)? onPhaseChanged;
  void Function(int totalSeconds)? onFinished;
  void Function()? onPauseResume;

  void start(WorkoutConfig config) {
    _timer?.cancel();
    _config = config;
    _currentSeries = 1;
    _elapsedTotal = 0;
    _phaseBeforePause = null;
    _isResumingFromPause = false;
    _beginPreparing();
  }

  void _beginPreparing() {
    final prev = _phase;
    _phase = WorkoutPhase.preparing;
    _secondsRemaining = _prepareSeconds;
    _currentPhaseTotal = _prepareSeconds;
    if (prev != _phase) onPhaseChanged?.call(prev, _phase);
    _emitTick();
    _runTimer();
  }

  void _beginExercise() {
    final prev = _phase;
    _phase = WorkoutPhase.exercise;
    _secondsRemaining = _config!.exerciseSeconds;
    _currentPhaseTotal = _config!.exerciseSeconds;
    if (prev != _phase) onPhaseChanged?.call(prev, _phase);
    _emitTick();
    _runTimer();
  }

  void _beginRest() {
    final prev = _phase;
    _phase = WorkoutPhase.rest;
    _secondsRemaining = _config!.restSeconds;
    _currentPhaseTotal = _config!.restSeconds;
    if (prev != _phase) onPhaseChanged?.call(prev, _phase);
    _emitTick();
    _runTimer();
  }

  void _runTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_phase != WorkoutPhase.preparing) _elapsedTotal++;
      _secondsRemaining--;
      if (_secondsRemaining <= 0) {
        _timer?.cancel();
        _advance();
      } else {
        _emitTick();
      }
    });
  }

  void _advance() {
    switch (_phase) {
      case WorkoutPhase.preparing:
        _beginExercise();
      case WorkoutPhase.exercise:
        if (_currentSeries < _config!.series) {
          _beginRest();
        } else {
          _finish();
        }
      case WorkoutPhase.rest:
        _currentSeries++;
        _beginExercise();
      default:
        break;
    }
  }

  void _finish() {
    final prev = _phase;
    _phase = WorkoutPhase.finished;
    onPhaseChanged?.call(prev, _phase);
    onFinished?.call(_elapsedTotal);
  }

  void _emitTick() {
    onTick?.call(_phase, _currentSeries, _secondsRemaining, _currentPhaseTotal);
  }

  void pause() {
    if (_phase != WorkoutPhase.exercise && _phase != WorkoutPhase.rest) return;
    _timer?.cancel();
    _phaseBeforePause = _phase;
    final prev = _phase;
    _phase = WorkoutPhase.paused;
    onPhaseChanged?.call(prev, _phase);
    _emitTick();
  }

  void resume() {
    if (_phase != WorkoutPhase.paused || _phaseBeforePause == null) return;
    if (_isResumingFromPause) return;
    _isResumingFromPause = true;
    onPauseResume?.call();
    _timer = Timer(const Duration(seconds: _resumeDelaySeconds), () {
      _isResumingFromPause = false;
      if (_phase != WorkoutPhase.paused) return;
      final prev = _phase;
      _phase = _phaseBeforePause!;
      _phaseBeforePause = null;
      onPhaseChanged?.call(prev, _phase);
      _emitTick();
      _runTimer();
    });
  }

  void stop() {
    _timer?.cancel();
    _isResumingFromPause = false;
    _phase = WorkoutPhase.idle;
  }

  void dispose() {
    _timer?.cancel();
  }
}
