import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/theme/app_theme.dart';
import 'features/shell/shell_screen.dart';
import 'features/splash/splash_screen.dart';
import 'features/ticket/ticket_screen.dart';
import 'features/game/asteroid_dodge_screen.dart';
import 'features/privacy/privacy_screen.dart';

// ── Transiciones ──────────────────────────────────────────────────────────────

Widget _fadeLift(
  BuildContext _,
  Animation<double> anim,
  Animation<double> __,
  Widget child,
) {
  final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
  return FadeTransition(
    opacity: curved,
    child: SlideTransition(
      position: Tween(begin: const Offset(0, 0.04), end: Offset.zero)
          .animate(curved),
      child: child,
    ),
  );
}

Widget _slideUp(
  BuildContext _,
  Animation<double> anim,
  Animation<double> __,
  Widget child,
) {
  final curved = CurvedAnimation(parent: anim, curve: Curves.easeOutCubic);
  return FadeTransition(
    opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut),
    child: SlideTransition(
      position: Tween(begin: const Offset(0, 0.10), end: Offset.zero)
          .animate(curved),
      child: child,
    ),
  );
}

Widget _slideRight(
  BuildContext _,
  Animation<double> anim,
  Animation<double> __,
  Widget child,
) =>
    SlideTransition(
      position: Tween(begin: const Offset(1.0, 0), end: Offset.zero).animate(
        CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
      ),
      child: child,
    );

// ── Router ────────────────────────────────────────────────────────────────────

final _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      pageBuilder: (ctx, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const SplashScreen(),
        transitionDuration: const Duration(milliseconds: 600),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    ),

    // ── Shell principal con swipe entre tabs ──────────────────────────────
    GoRoute(
      path: '/',
      pageBuilder: (ctx, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const ShellScreen(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: _fadeLift,
      ),
    ),

    // ── Rutas modales fuera del shell ─────────────────────────────────────
    GoRoute(
      path: '/ticket/:ticketId',
      pageBuilder: (ctx, state) => CustomTransitionPage(
        key: state.pageKey,
        child: TicketScreen(
          ticketId: state.pathParameters['ticketId']!,
          ownerName: state.uri.queryParameters['name'],
        ),
        transitionDuration: const Duration(milliseconds: 550),
        transitionsBuilder: _slideUp,
      ),
    ),
    GoRoute(
      path: '/game',
      pageBuilder: (ctx, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const AsteroidDodgeScreen(),
        transitionDuration: const Duration(milliseconds: 500),
        transitionsBuilder: _slideUp,
      ),
    ),
    GoRoute(
      path: '/privacy',
      pageBuilder: (ctx, state) => CustomTransitionPage(
        key: state.pageKey,
        child: const PrivacyScreen(),
        transitionDuration: const Duration(milliseconds: 400),
        transitionsBuilder: _slideRight,
      ),
    ),
  ],
);

// ── App ───────────────────────────────────────────────────────────────────────

class StratosphereApp extends StatelessWidget {
  const StratosphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Strat',
      theme: AppTheme.dark,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
