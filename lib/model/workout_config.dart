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
