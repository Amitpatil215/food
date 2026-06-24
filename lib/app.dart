import 'package:flutter/material.dart';
import 'package:food/data/app_services.dart';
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

class _AppBootstrap extends StatefulWidget {
  const _AppBootstrap();

  @override
  State<_AppBootstrap> createState() => _AppBootstrapState();
}

class _AppBootstrapState extends State<_AppBootstrap> {
  bool _ready = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    try {
      await AppServices.open();
      if (!mounted) return;

      await context.read<SettingsProvider>().initialize();
      if (!mounted) return;
      await context.read<FoodProvider>().initialize();
      if (!mounted) return;
      await context.read<LogProvider>().initialize();
      if (!mounted) return;

      setState(() => _ready = true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_error != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Text('Failed to start: $_error',
                style: const TextStyle(color: AppColors.textPrimary)),
          ),
        ),
      );
    }

    if (!_ready) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.accent),
        ),
      );
    }

    return const MainShell();
  }
}
