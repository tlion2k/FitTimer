import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../model/workout_config.dart';
import '../../timer/workout_state.dart';
import '../../viewmodel/workout_viewmodel.dart';

class WorkoutScreen extends ConsumerStatefulWidget {
  final WorkoutConfig config;

  const WorkoutScreen({super.key, required this.config});

  @override
  ConsumerState<WorkoutScreen> createState() => _WorkoutScreenState();
}

class _WorkoutScreenState extends ConsumerState<WorkoutScreen> {
  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(workoutProvider.notifier)
        ..onFinished = (total) {
          if (mounted) {
            WakelockPlus.disable();
            context.go('/finish', extra: total);
          }
        }
        ..start(widget.config);
    });
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    ref.read(workoutProvider.notifier).stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(workoutProvider);
    final notifier = ref.read(workoutProvider.notifier);
    final color = _phaseColor(state.phase);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.config.exerciseName,
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(_phaseLabel(state.phase), style: AppTextStyles.stateLabel),
                ),
              ),
              const Spacer(),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: Text(
                  state.formattedTime,
                  key: ValueKey(state.isPreparing),
                  style: state.isPreparing
                      ? AppTextStyles.timer.copyWith(fontSize: 140, color: color)
                      : AppTextStyles.timer,
                  textAlign: TextAlign.center,
                ),
              ),
              const Spacer(),
              if (state.isPreparing)
                Text(
                  'Serie 1 / ${state.totalSeries}',
                  style: AppTextStyles.subtitle,
                  textAlign: TextAlign.center,
                )
              else
                Text(
                  'Serie ${state.currentSeries} / ${state.totalSeries}',
                  style: AppTextStyles.subtitle,
                  textAlign: TextAlign.center,
                ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: state.progress,
                  backgroundColor: AppColors.surface,
                  color: color,
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 40),
              if (state.isPreparing)
                ElevatedButton(
                  onPressed: () {
                    notifier.stop();
                    context.go('/');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.danger,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('Cancelar'),
                )
              else
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: state.isPaused ? notifier.resume : notifier.pause,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.surface,
                          foregroundColor: Colors.white,
                        ),
                        child: Text(state.isPaused ? 'Reanudar' : 'Pausar'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          notifier.stop();
                          context.go('/');
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.danger,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Finalizar'),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Color _phaseColor(WorkoutPhase phase) => switch (phase) {
        WorkoutPhase.preparing => AppColors.paused,
        WorkoutPhase.exercise => AppColors.exercise,
        WorkoutPhase.rest => AppColors.rest,
        WorkoutPhase.paused => AppColors.paused,
        _ => AppColors.finished,
      };

  String _phaseLabel(WorkoutPhase phase) => switch (phase) {
        WorkoutPhase.preparing => 'PREPÁRATE',
        WorkoutPhase.exercise => 'EJERCICIO',
        WorkoutPhase.rest => 'DESCANSO',
        WorkoutPhase.paused => 'PAUSA',
        _ => 'LISTO',
      };
}
