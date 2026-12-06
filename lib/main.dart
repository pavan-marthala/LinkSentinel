import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import 'core/DI/injection.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_routes.dart';
import 'ui/home_screen.dart';
import 'ui/intercept_screen.dart';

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
    final initialLocation =
        widget.initialRouteOverride ??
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
    return MaterialApp.router(
      routerConfig: _goRouter,
      title: 'LinkSentinel',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
    );
  }
}
