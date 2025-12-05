import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/auth/base_auth_user_provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  BaseAuthUser? initialUser;
  BaseAuthUser? user;
  bool showSplashImage = true;
  String? _redirectLocation;

  /// Determines whether the app will refresh and build again when a sign
  /// in or sign out happens. This is useful when the app is launched or
  /// on an unexpected logout. However, this must be turned off when we
  /// intend to sign in/out and then navigate or perform any actions after.
  /// Otherwise, this will trigger a refresh and interrupt the action(s).
  bool notifyOnAuthChange = true;

  bool get loading => user == null || showSplashImage;
  bool get loggedIn => user?.loggedIn ?? false;
  bool get initiallyLoggedIn => initialUser?.loggedIn ?? false;
  bool get shouldRedirect => loggedIn && _redirectLocation != null;

  String getRedirectLocation() => _redirectLocation!;
  bool hasRedirect() => _redirectLocation != null;
  void setRedirectLocationIfUnset(String loc) => _redirectLocation ??= loc;
  void clearRedirectLocation() => _redirectLocation = null;

  /// Mark as not needing to notify on a sign in / out when we intend
  /// to perform subsequent actions (such as navigation) afterwards.
  void updateNotifyOnAuthChange(bool notify) => notifyOnAuthChange = notify;

  void update(BaseAuthUser newUser) {
    final shouldUpdate =
        user?.uid == null || newUser.uid == null || user?.uid != newUser.uid;
    initialUser ??= newUser;
    user = newUser;
    // Refresh the app on auth change unless explicitly marked otherwise.
    // No need to update unless the user has changed.
    if (notifyOnAuthChange && shouldUpdate) {
      notifyListeners();
    }
    // Once again mark the notifier as needing to update on auth change
    // (in order to catch sign in / out events).
    updateNotifyOnAuthChange(true);
  }

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => appStateNotifier.loggedIn
          ? PaginaPrincipalWidget()
          : PaginaLoginOUCadastroWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => appStateNotifier.loggedIn
              ? PaginaPrincipalWidget()
              : PaginaLoginOUCadastroWidget(),
        ),
        FFRoute(
          name: PaginaLoginOUCadastroWidget.routeName,
          path: PaginaLoginOUCadastroWidget.routePath,
          builder: (context, params) => PaginaLoginOUCadastroWidget(),
        ),
        FFRoute(
          name: PaginaCadastroProdutoWidget.routeName,
          path: PaginaCadastroProdutoWidget.routePath,
          builder: (context, params) => PaginaCadastroProdutoWidget(),
        ),
        FFRoute(
          name: DetalheItemWidget.routeName,
          path: DetalheItemWidget.routePath,
          builder: (context, params) => DetalheItemWidget(
            itemRef: params.getParam(
              'itemRef',
              ParamType.DocumentReference,
              isList: false,
              collectionNamePath: ['itens'],
            ),
          ),
        ),
        FFRoute(
          name: PaginaPrincipalWidget.routeName,
          path: PaginaPrincipalWidget.routePath,
          builder: (context, params) => PaginaPrincipalWidget(),
        ),
        FFRoute(
          name: PagAdmiWidget.routeName,
          path: PagAdmiWidget.routePath,
          builder: (context, params) => PagAdmiWidget(),
        ),
        FFRoute(
          name: QrCodeLeitorWidget.routeName,
          path: QrCodeLeitorWidget.routePath,
          builder: (context, params) => QrCodeLeitorWidget(),
        ),
        FFRoute(
          name: ListViewItens01Widget.routeName,
          path: ListViewItens01Widget.routePath,
          builder: (context, params) => ListViewItens01Widget(),
        ),
        FFRoute(
          name: ListViewItens02Widget.routeName,
          path: ListViewItens02Widget.routePath,
          builder: (context, params) => ListViewItens02Widget(),
        ),
        FFRoute(
          name: DetalheItemCopyWidget.routeName,
          path: DetalheItemCopyWidget.routePath,
          builder: (context, params) => DetalheItemCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemCopy2Widget.routeName,
          path: DetalheItemCopy2Widget.routePath,
          builder: (context, params) => DetalheItemCopy2Widget(),
        ),
        FFRoute(
          name: DetalheItemCopyCopyWidget.routeName,
          path: DetalheItemCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemCopyCopyWidget(),
        ),
        FFRoute(
          name: SemItensWidget.routeName,
          path: SemItensWidget.routePath,
          builder: (context, params) => SemItensWidget(),
        ),
        FFRoute(
          name: DetalheItemCopyCopyCopyWidget.routeName,
          path: DetalheItemCopyCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemCopyCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemCopyCopyCopyCopyWidget.routeName,
          path: DetalheItemCopyCopyCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemCopyCopyCopyCopyWidget(),
        ),
        FFRoute(
          name: ListViewItens03Widget.routeName,
          path: ListViewItens03Widget.routePath,
          builder: (context, params) => ListViewItens03Widget(),
        ),
        FFRoute(
          name: ListViewItens04Widget.routeName,
          path: ListViewItens04Widget.routePath,
          builder: (context, params) => ListViewItens04Widget(),
        ),
        FFRoute(
          name: DetalheItemCopy2CopyWidget.routeName,
          path: DetalheItemCopy2CopyWidget.routePath,
          builder: (context, params) => DetalheItemCopy2CopyWidget(),
        ),
        FFRoute(
          name: DetalheItemCopy2CopyCopyWidget.routeName,
          path: DetalheItemCopy2CopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemCopy2CopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemCopy2CopyCopyCopyWidget.routeName,
          path: DetalheItemCopy2CopyCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemCopy2CopyCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemgarrafaWidget.routeName,
          path: DetalheItemgarrafaWidget.routePath,
          builder: (context, params) => DetalheItemgarrafaWidget(),
        ),
        FFRoute(
          name: DetalheItemgarrafaCopyWidget.routeName,
          path: DetalheItemgarrafaCopyWidget.routePath,
          builder: (context, params) => DetalheItemgarrafaCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemgarrafaCopyCopyWidget.routeName,
          path: DetalheItemgarrafaCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemgarrafaCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemgarrafaCopyCopyCopyWidget.routeName,
          path: DetalheItemgarrafaCopyCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemgarrafaCopyCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemgarrafaCopyCopyCopyCopyWidget.routeName,
          path: DetalheItemgarrafaCopyCopyCopyCopyWidget.routePath,
          builder: (context, params) =>
              DetalheItemgarrafaCopyCopyCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemCarteiraWidget.routeName,
          path: DetalheItemCarteiraWidget.routePath,
          builder: (context, params) => DetalheItemCarteiraWidget(),
        ),
        FFRoute(
          name: DetalheItemCarteiraCopyWidget.routeName,
          path: DetalheItemCarteiraCopyWidget.routePath,
          builder: (context, params) => DetalheItemCarteiraCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemCarteiraCopyCopyWidget.routeName,
          path: DetalheItemCarteiraCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemCarteiraCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemOculosWidget.routeName,
          path: DetalheItemOculosWidget.routePath,
          builder: (context, params) => DetalheItemOculosWidget(),
        ),
        FFRoute(
          name: DetalheItemOculosCopyWidget.routeName,
          path: DetalheItemOculosCopyWidget.routePath,
          builder: (context, params) => DetalheItemOculosCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemOculosCopyCopyWidget.routeName,
          path: DetalheItemOculosCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemOculosCopyCopyWidget(),
        ),
        FFRoute(
          name: DetalheItemOculosCopyCopyCopyWidget.routeName,
          path: DetalheItemOculosCopyCopyCopyWidget.routePath,
          builder: (context, params) => DetalheItemOculosCopyCopyCopyWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void goNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : goNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void pushNamedAuth(
    String name,
    bool mounted, {
    Map<String, String> pathParameters = const <String, String>{},
    Map<String, String> queryParameters = const <String, String>{},
    Object? extra,
    bool ignoreRedirect = false,
  }) =>
      !mounted || GoRouter.of(this).shouldRedirect(ignoreRedirect)
          ? null
          : pushNamed(
              name,
              pathParameters: pathParameters,
              queryParameters: queryParameters,
              extra: extra,
            );

  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension GoRouterExtensions on GoRouter {
  AppStateNotifier get appState => AppStateNotifier.instance;
  void prepareAuthEvent([bool ignoreRedirect = false]) =>
      appState.hasRedirect() && !ignoreRedirect
          ? null
          : appState.updateNotifyOnAuthChange(false);
  bool shouldRedirect(bool ignoreRedirect) =>
      !ignoreRedirect && appState.hasRedirect();
  void clearRedirectLocation() => appState.clearRedirectLocation();
  void setRedirectLocationIfUnset(String location) =>
      appState.updateNotifyOnAuthChange(false);
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
    List<String>? collectionNamePath,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
      collectionNamePath: collectionNamePath,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        redirect: (context, state) {
          if (appStateNotifier.shouldRedirect) {
            final redirectLocation = appStateNotifier.getRedirectLocation();
            appStateNotifier.clearRedirectLocation();
            return redirectLocation;
          }

          if (requireAuth && !appStateNotifier.loggedIn) {
            appStateNotifier.setRedirectLocationIfUnset(state.uri.toString());
            return '/paginaLoginOUCadastro';
          }
          return null;
        },
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = appStateNotifier.loading
              ? Center(
                  child: SizedBox(
                    width: 50.0,
                    height: 50.0,
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        FlutterFlowTheme.of(context).primary,
                      ),
                    ),
                  ),
                )
              : page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
