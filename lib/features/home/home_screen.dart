import 'package:flutter/material.dart';
import 'package:food/config/home_sections.dart';
import 'package:food/features/home/widgets/food_section_row.dart';
import 'package:food/features/home/widgets/recent_section_row.dart';
import 'package:food/features/home/widgets/home_search_bar.dart';
import 'package:food/features/home/widgets/macro_strip.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/app_logo.dart';
import 'package:food/widgets/food_grid_skeleton.dart';
import 'package:food/widgets/skeleton_box.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _refreshToday());
  }

  Future<void> _refreshToday() async {
    if (!mounted) return;
    await context.read<LogProvider>().loadForDate(DateTime.now());
    if (!mounted) return;
  }

  @override
  Widget build(BuildContext context) {
    final food = context.watch<FoodProvider>();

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
      body: food.isLoading
          ? ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                const SizedBox(height: 8),
                const MacroCardSkeleton(),
                const SizedBox(height: 16),
                const SkeletonBox(
                  width: double.infinity,
                  height: 48,
                  borderRadius: 12,
                ),
                const SizedBox(height: 24),
                const FoodGridSkeleton(itemCount: 4),
              ],
            )
          : RefreshIndicator(
              color: AppColors.accent,
              onRefresh: () async {
                await food.refresh();
                await _refreshToday();
              },
              child: ListView(
                padding: const EdgeInsets.only(bottom: 24),
                children: [
                  const SizedBox(height: 8),
                  const MacroStrip(),
                  const SizedBox(height: 16),
                  const HomeSearchBar(),
                  const SizedBox(height: 8),
                  const RecentSectionRow(),
                  ...homeSections.map(
                    (s) => FoodSectionRow(section: s),
                  ),
                ],
              ),
            ),
    );
  }
}
