import 'package:flutter/material.dart';
import 'package:food/features/shell/main_shell.dart';
import 'package:food/providers/date_provider.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/providers/settings_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:provider/provider.dart';

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => NavigationProvider()),
        ChangeNotifierProvider(create: (_) => DateProvider()),
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => FoodProvider()),
        ChangeNotifierProvider(create: (_) => LogProvider()),
      ],
      child: MaterialApp(
        title: 'Food',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark(),
        home: const _AppBootstrap(),
      ),
    );
  }
}

/// Initializes providers then shows the main shell.
class _AppBootstrap extends StatefulWidget {
  const _AppBootstrap();

  @override
  State<_AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends State<_AppBootstrap> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _init());
  }

  Future<void> _init() async {
    final settings = context.read<SettingsProvider>();
    final food = context.read<FoodProvider>();
    final log = context.read<LogProvider>();
    await settings.initialize();
    if (!mounted) return;
    await food.initialize();
    if (!mounted) return;
    await log.initialize();
  }

  @override
  Widget build(BuildContext context) {
    return const MainShell();
  }
}
