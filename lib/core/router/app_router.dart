import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:people_randomizer/features/person/presentation/person_router.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter appRouter = GoRouter(
    initialLocation: '/',
    observers: [routeObserver],
    routes: [...PersonRouter.routes],
  );
}

final routeObserver = RouteObserver<ModalRoute<void>>();
