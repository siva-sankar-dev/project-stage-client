import 'package:client_app/app/navigation/app_nav.dart';
import 'package:client_app/modules/onboarding/presentation/view/auth_view.dart';
import 'package:client_app/modules/onboarding/presentation/view/onboarding_view.dart';
import 'package:client_app/modules/onboarding/presentation/view/splash_view.dart';
import 'package:client_app/modules/tickets/presentation/view/ticket_view.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

enum Routes {
  splash("/"),
  onboarding("/onboarding"),
  auth("/auth"),
  app("/app"),
  tickets("/tickets");

  final String name;
  const Routes(this.name);
}

final splash = GoRoute(
  path: Routes.splash.name,
  name: Routes.splash.name,
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: const SplashView(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  },
);

final onboarding = GoRoute(
  path: Routes.onboarding.name,
  name: Routes.onboarding.name,
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: const OnboardingView(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  },
);

final auth = GoRoute(
  path: Routes.auth.name,
  name: Routes.auth.name,
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: const AuthView(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  },
);

final app = GoRoute(
  path: Routes.app.name,
  name: Routes.app.name,
  routes: [tickets],
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: const AppNav(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(opacity: animation, child: child);
      },
    );
  },
);
final tickets = GoRoute(
  path: Routes.tickets.name,
  name: Routes.tickets.name,
  pageBuilder: (context, state) {
    return CustomTransitionPage(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 350),
      child: const TicketView(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final fade = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );

        final slide = Tween<Offset>(
          begin: const Offset(0, 0.05),
          end: Offset.zero,
        ).animate(fade);

        final scale = Tween<double>(
          begin: 0.98,
          end: 1.0,
        ).animate(fade);

        return FadeTransition(
          opacity: fade,
          child: SlideTransition(
            position: slide,
            child: ScaleTransition(
              scale: scale,
              child: child,
            ),
          ),
        );
      },
    );
  },
);


final goRouter = GoRouter(
  initialLocation: "/",
  routes: [splash, onboarding, auth, app],
);

//MARK: - Extensions
extension RoutesExtension on BuildContext {
  Future<T?> pushTo<T>(Routes route, {Object? extra}) {
    return pushNamed<T>(route.name, extra: extra);
  }

  void pushReplacementTo(Routes route, {Object? extra}) =>
      pushReplacementNamed(route.name, extra: extra);

  /// Replace current screen with splash
  void replaceWithSplash() => pushReplacementNamed("/");

  void popRoute() => pop();

  bool canPopRoute() => canPop();
}
