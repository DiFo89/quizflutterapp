import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:quizgameflutterapp/core/presentation/riverpod/selected_user_state_notifier.dart';
import 'package:quizgameflutterapp/features/login/presentation/screen/login_screen.dart';
import 'package:quizgameflutterapp/features/quiz/presentation/screens/quiz_screen.dart';
import 'package:quizgameflutterapp/features/scores/presentation/screens/scores_screen.dart';

import '../../../features/home/presentation/screens/home_screen.dart';
import '../../presentation/riverpod/go_router_riverpod.dart';
import '../../presentation/screens/route_error_screen.dart';

class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}

final _rootNavigatorKey = GlobalKey<NavigatorState>();

//final _shellNavigatorHome = GlobalKey<NavigatorState>(debugLabel: 'shellHome');
//final _shellNavigatorStocks = GlobalKey<NavigatorState>(debugLabel: 'shellStocks');
//final _shellNavigatorCart = GlobalKey<NavigatorState>(debugLabel: 'shellCart');

class AppRouter {
  final WidgetRef _ref;

  AppRouter(this._ref);
  CustomTransitionPage _buildPageWithDefaultTransition<T>({
    required BuildContext context,
    required GoRouterState state,
    required Widget child,
    Widget Function(BuildContext, GoRouterState)? customBuilder,
  }) {
    return CustomTransitionPage<T>(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        final tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: Curves.ease));
        animation.drive(tween);

        return FadeTransition(
          opacity: animation,
          child: customBuilder == null ? child : customBuilder(context, state),
        );
      },
    );
  }

  // ignore: unused_element
  Page<dynamic> Function(BuildContext, GoRouterState) _defaultPageBuilder<T>(
    Widget child, [
    Widget Function(BuildContext, GoRouterState)? customBuilder,
  ]) => (BuildContext context, GoRouterState state) {
    return _buildPageWithDefaultTransition<T>(
      context: context,
      state: state,
      child: child,
      customBuilder: customBuilder,
    );
  };

  late final GoRouter router = GoRouter(
    //observers: [GoRouterObserver(_bannerController, _adsData)],
    navigatorKey: _rootNavigatorKey,
    initialLocation: HomeScreen.routeName,
    refreshListenable: GoRouterRefreshStream(
      _ref.watch(GoRouterRiverpod.goRouterRiverpodProvider.notifier).stream,
    ),
    redirect: (context, state) async {
      if (!_ref.read(SelectedUserStateNotifier.isLoginProvider)) {
        return LoginScreen.routeName;
      }
      if (state.fullPath == LoginScreen.routeName) {
        return HomeScreen.routeName;
      }
      return null;
    },

    errorBuilder: (context, state) {
      return RouteErrorScreen(state: state);
    },
    routes: [
      GoRoute(
        path: LoginScreen.routeName,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: HomeScreen.routeName,
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: ScoresScreen.routeName,
            builder: (context, state) => const ScoresScreen(),
          ),
          GoRoute(
            path: QuizScreen.routeName,
            builder: (context, state) => const QuizScreen(),
          ),
        ],
      ),
      /*GoRoute(
        path: ShopCartScreen.routeName,
        pageBuilder: (context, state) =>
            const NoTransitionPage(child: ShopCartScreen()),
        routes: [
          GoRoute(
            path: OrderMakeScreen.routeName,
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: OrderMakeScreen()),
            //routes: [],
          ),
        ],
      ),
      GoRoute(
        path: CitySelectorScreen.routeName,
        builder: (context, state) => const CitySelectorScreen(),
      ),
      StatefulShellRoute.indexedStack(
          pageBuilder: (context, state, navigationShell) {
            return _buildPageWithDefaultTransition(
                context: context,
                state: state,
                child: BottomBarScreen(navigationShell: navigationShell));
          },
          builder: (context, state, navigationShell) {
            return BottomBarScreen(navigationShell: navigationShell);
          },
          branches: [
            StatefulShellBranch(navigatorKey: _shellNavigatorHome, routes: [
              StatefulShellRoute.indexedStack(
                builder: (context, state, menuNavShell) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    _ref
                        .read(AppBarNavshellStateNotifier
                            .navStateProvider.notifier)
                        .setNavShell(menuNavShell);
                  });

                  return MenuAppbarScreen(navigationShell: menuNavShell);
                },
                branches: [
                  StatefulShellBranch(routes: [
                    GoRoute(
                      path: HomeScreen.routeName,
                      builder: (context, state) {
                        return const HomeScreen();
                      },
                      pageBuilder: (context, state) {
                        return const NoTransitionPage(child: HomeScreen());
                      },

                      //routes: [],
                    ),
                  ]),
                  ...List.generate(
                    _categories.length,
                    (index) => StatefulShellBranch(routes: [
                      GoRoute(
                          path: '${ProductTypeScreen.routeName}-$index',
                          pageBuilder: (context, state) {
                            return NoTransitionPage(
                                child: ProductTypeScreen(
                              type: _categories[index].menuType,
                            ));
                          }
                          //routes: [],
                          ),
                    ]),
                  ),
                ],
              ),
            ]),
            StatefulShellBranch(navigatorKey: _shellNavigatorStocks, routes: [
              AppBarShellRoute(
                  builder: (context, state, child) {
                    return AppBarScreen(child: child);
                  },
                  routes: [
                    GoRoute(
                      path: StocksScreen.routeName,
                      pageBuilder: (context, state) =>
                          const NoTransitionPage(child: StocksScreen()),
                      //routes: [],
                    ),
                  ])
            ]),
            StatefulShellBranch(navigatorKey: _shellNavigatorCart, routes: [
              GoRoute(
                path: ShopCartScreen.routeName,
                pageBuilder: (context, state) =>
                    const NoTransitionPage(child: ShopCartScreen()),
                routes: [
                  GoRoute(
                    path: OrderMakeScreen.routeName,
                    pageBuilder: (context, state) =>
                        const NoTransitionPage(child: OrderMakeScreen()),
                    //routes: [],
                  ),
                ],
              ),
            ]),
          ])
      /*GoRoute(
        path: SpineCutSceneScreen.routeName,
        builder: (context, state) {
          final Object? model;
          if (state.extra != null) {
            model = state.extra;
          } else {
            model = _extra['introObject'];
          }
          if (model != null && model is SpineCutSceneScreenModel) {
            return SpineCutSceneScreen(
              key: Key('cutScene ${model.hashCode}'),
              model: model,
            );
          }
          return const SpineCutSceneScreen();
        },
      ),*/*/
    ],
  );
}

class AppBarShellRoute extends ShellRoute {
  AppBarShellRoute({required super.builder, required super.routes});
}
