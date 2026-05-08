import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../../model/workout_config.dart';

class ConfigureScreen extends StatefulWidget {
  const ConfigureScreen({super.key});

  @override
  State<ConfigureScreen> createState() => _ConfigureScreenState();
}

class _ConfigureScreenState extends State<ConfigureScreen> {
  final _nameController = TextEditingController(text: 'Ejercicio');
  int _exerciseSeconds = 30;
  int _restSeconds = 10;
  int _series = 3;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _startWorkout() {
    final name = _nameController.text.trim();
    final config = WorkoutConfig(
      exerciseName: name.isEmpty ? 'Ejercicio' : name,
      exerciseSeconds: _exerciseSeconds,
      restSeconds: _restSeconds,
      series: _series,
    );
    context.push('/workout', extra: config);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configurar rutina')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: _nameController,
                style: AppTextStyles.body,
                textCapitalization: TextCapitalization.sentences,
                decoration: const InputDecoration(labelText: 'Nombre del ejercicio'),
              ),
              const SizedBox(height: 32),
              _NumberPicker(
                label: 'Tiempo de ejercicio',
                value: _exerciseSeconds,
                unit: 'seg',
                min: 5,
                max: 300,
                step: 5,
                onChanged: (v) => setState(() => _exerciseSeconds = v),
              ),
              const SizedBox(height: 24),
              _NumberPicker(
                label: 'Tiempo de descanso',
                value: _restSeconds,
                unit: 'seg',
                min: 5,
                max: 120,
                step: 5,
                onChanged: (v) => setState(() => _restSeconds = v),
              ),
              const SizedBox(height: 24),
              _NumberPicker(
                label: 'Series',
                value: _series,
                unit: 'series',
                min: 1,
                max: 20,
                step: 1,
                onChanged: (v) => setState(() => _series = v),
              ),
              const SizedBox(height: 48),
              ElevatedButton(
                onPressed: _startWorkout,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Iniciar rutina'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NumberPicker extends StatelessWidget {
  final String label;
  final int value;
  final String unit;
  final int min;
  final int max;
  final int step;
  final ValueChanged<int> onChanged;

  const _NumberPicker({
    required this.label,
    required this.value,
    required this.unit,
    required this.min,
    required this.max,
    required this.step,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.subtitle),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: value > min ? () => onChanged(value - step) : null,
                icon: const Icon(Icons.remove, color: Colors.white),
                iconSize: 28,
                padding: const EdgeInsets.all(16),
              ),
              Expanded(
                child: Text(
                  '$value $unit',
                  style: AppTextStyles.title,
                  textAlign: TextAlign.center,
                ),
              ),
              IconButton(
                onPressed: value < max ? () => onChanged(value + step) : null,
                icon: const Icon(Icons.add, color: Colors.white),
                iconSize: 28,
                padding: const EdgeInsets.all(16),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
