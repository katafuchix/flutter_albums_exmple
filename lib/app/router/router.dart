import 'package:go_router/go_router.dart';
import '../../screen/splash/splash_screen.dart';
import '../../screen/home/home_screen.dart';

abstract class Routers {
  static final router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => SplashScreen()),
      GoRoute(path: '/HomeScreen', builder: (context, state) => HomeScreen()),
    ],
  );
}
