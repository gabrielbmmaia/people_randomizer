import 'package:go_router/go_router.dart';
import 'package:people_randomizer/features/person/presentation/person_router.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter appRouter = GoRouter(
    initialLocation: '/',
    routes: [...PersonRouter.routes],
  );
}
