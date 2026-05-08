import 'package:go_router/go_router.dart';
import '../ui/screens/home_screen.dart';
import '../ui/screens/configure_screen.dart';
import '../ui/screens/workout_screen.dart';
import '../ui/screens/finish_screen.dart';
import '../model/workout_config.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, _) => const HomeScreen(),
    ),
    GoRoute(
      path: '/configure',
      builder: (context, _) => const ConfigureScreen(),
    ),
    GoRoute(
      path: '/workout',
      builder: (_, state) => WorkoutScreen(config: state.extra as WorkoutConfig),
    ),
    GoRoute(
      path: '/finish',
      builder: (_, state) => FinishScreen(totalSeconds: state.extra as int),
    ),
  ],
);
