import 'package:go_router/go_router.dart';
import 'package:people_randomizer/features/person/presentation/pages/home_page.dart';

class PersonRouter {
  const PersonRouter._();

  static final routes = <GoRoute>[
    GoRoute(
      path: '/',
      name: HomePage.routerName,
      builder: (context, state) {
        return HomePage();
      },
    ),
  ];
}
