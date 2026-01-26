import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TransactionEffect {
  const TransactionEffect._();

  static CustomTransitionPage effect({
    required LocalKey key,
    required Widget child,
  }) {
    return CustomTransitionPage(
      key: key,
      child: child,
      transitionDuration: const Duration(milliseconds: 400),
      reverseTransitionDuration: const Duration(milliseconds: 400),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curve = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutQuart,
        );

        final slideIn = Tween<Offset>(
          begin: const Offset(0.05, 0),
          end: Offset.zero,
        ).animate(curve);

        final fadeIn = Tween<double>(begin: 0.0, end: 1.0).animate(curve);

        return FadeTransition(
          opacity: fadeIn,
          child: SlideTransition(position: slideIn, child: child),
        );
      },
    );
  }
}
