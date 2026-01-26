import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:people_randomizer/core/animations/transaction_effect.dart';
import 'package:people_randomizer/features/person/domain/entities/person_entity.dart';
import 'package:people_randomizer/features/person/presentation/pages/home_page.dart';
import 'package:people_randomizer/features/person/presentation/pages/persistance_people_page.dart';
import 'package:people_randomizer/features/person/presentation/pages/person_details_page.dart';

class PersonRouter {
  const PersonRouter._();

  static final routes = <GoRoute>[
    GoRoute(
      path: HomePage.routerPath,
      name: HomePage.routerName,
      pageBuilder: (context, state) {
        return TransactionEffect.effect(key: state.pageKey, child: HomePage());
      },
    ),
    GoRoute(
      path: PersistencePeoplePage.routerPath,
      name: PersistencePeoplePage.routerName,
      pageBuilder: (context, state) {
        return TransactionEffect.effect(
          key: state.pageKey,
          child: PersistencePeoplePage(),
        );
      },
    ),
    GoRoute(
      path: PersonDetailsPage.routerPath,
      name: PersonDetailsPage.routerName,
      pageBuilder: (context, state) {
        final person = state.extra as PersonEntity;
        return TransactionEffect.effect(
          key: state.pageKey,
          child: PersonDetailsPage(person: person),
        );
      },
    ),
  ];

  static void navigateToPersistencePeoplePage(BuildContext context) async {
    context.push(PersistencePeoplePage.routerPath);
  }

  static void navigateToPersonDetailsPage(
    BuildContext context, {
    required PersonEntity person,
  }) async {
    context.push(PersonDetailsPage.routerPath, extra: person);
  }
}
