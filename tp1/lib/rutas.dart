import 'package:go_router/go_router.dart';
import 'package:tp1/pantalla/home.dart';
import 'package:tp1/pantalla/login.dart';




final rutaGen = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ],
);





