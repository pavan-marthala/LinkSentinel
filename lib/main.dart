import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/DI/injection.dart';
import 'core/features/inspector/presentation/logic/intercept_bloc.dart';
import 'core/features/inspector/presentation/ui/intercept_screen.dart';
import 'core/features/vault/data/model/vault_models.dart';
import 'core/features/vault/presentation/logic/home_bloc.dart';
import 'core/features/vault/presentation/logic/vault_bloc.dart';
import 'core/features/vault/presentation/ui/home_screen.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const LinkSentinelApp());
}

class LinkSentinelApp extends StatefulWidget {
  const LinkSentinelApp({super.key, this.initialRouteOverride});

  final String? initialRouteOverride;

  @override
  State<LinkSentinelApp> createState() => _LinkSentinelAppState();
}

class _LinkSentinelAppState extends State<LinkSentinelApp> {
  late final GoRouter _goRouter;

  @override
  void initState() {
    super.initState();
    final platformRoute =
        WidgetsBinding.instance.platformDispatcher.defaultRouteName;
    final initialLocation = widget.initialRouteOverride ??
        (platformRoute == AppRoutes.intercept
            ? AppRoutes.intercept
            : AppRoutes.home);

    _goRouter = GoRouter(
      initialLocation: initialLocation,
      navigatorKey: rootNavigatorKey,
      routes: [
        GoRoute(
          path: AppRoutes.home,
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: AppRoutes.intercept,
          builder: (context, state) => const InterceptScreen(),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _goRouter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => getIt<HomeBloc>()..add(const LoadHomeEvent()),
        ),
        BlocProvider(
          create: (_) => getIt<VaultBloc>()..add(const LoadVaultEvent()),
        ),
        BlocProvider(create: (_) => getIt<InterceptBloc>()),
      ],
      child: BlocBuilder<HomeBloc, HomeState>(
        buildWhen: (prev, curr) =>
            prev.preferences.themeMode != curr.preferences.themeMode,
        builder: (context, homeState) {
          final themeMode = switch (homeState.preferences.themeMode) {
            AppThemeMode.system => ThemeMode.system,
            AppThemeMode.light => ThemeMode.light,
            AppThemeMode.dark => ThemeMode.dark,
          };
          return MaterialApp.router(
            routerConfig: _goRouter,
            title: 'LinkSentinel',
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: themeMode,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
