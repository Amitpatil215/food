import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/app_logo.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            const AppLogo(),
            const SizedBox(width: 10),
            Text('Food', style: Theme.of(context).textTheme.titleMedium),
          ],
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.home_outlined, size: 48, color: AppColors.textSecondary),
            const SizedBox(height: 12),
            Text('Home', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              'Macro strip & food sections — Phase 5',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
