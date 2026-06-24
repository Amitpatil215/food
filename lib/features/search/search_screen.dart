import 'package:flutter/material.dart';
import 'package:food/core/log_actions.dart';
import 'package:food/features/add_food/add_food_screen.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/navigation_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/compact_food_card.dart';
import 'package:food/widgets/filter_chip_row.dart';
import 'package:food/widgets/empty_state.dart';
import 'package:food/widgets/food_grid_skeleton.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, this.autofocus = false});

  final bool autofocus;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    final food = context.read<FoodProvider>();
    _controller = TextEditingController(text: food.searchQuery);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _quickAdd(BuildContext context, String foodId) =>
      addFoodToLog(context, foodId);

  void _clearFilters() {
    context.read<FoodProvider>().clearFilters();
    _controller.clear();
  }

  String _resultsLabel(FoodProvider food, int count) {
    final n = '$count food${count == 1 ? '' : 's'}';
    if (food.isShowingRecommendations) return 'Recommended · $n';
    return '$count result${count == 1 ? '' : 's'}';
  }

  @override
  Widget build(BuildContext context) {
    final food = context.watch<FoodProvider>();
    final nav = context.watch<NavigationProvider>();
    final results = food.searchDisplayFoods;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Search'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            tooltip: 'Add custom food',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddFoodScreen()),
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: TextField(
              controller: _controller,
              autofocus: widget.autofocus,
              onChanged: food.setSearchQuery,
              decoration: InputDecoration(
                hintText: 'Search food...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: AppColors.card,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                  borderSide: const BorderSide(color: AppColors.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppTheme.cardRadius),
                  borderSide:
                      const BorderSide(color: AppColors.accent, width: 2),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          FilterChipRow(
            activeFilters: food.activeFilters,
            onToggle: food.toggleFilter,
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              _resultsLabel(food, results.length),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          if (food.isLoading)
            const Expanded(
              child: FoodGridSkeleton(crossAxisCount: SearchFoodGrid.crossAxisCount),
            )
          else if (food.error != null)
            Expanded(
              child: EmptyState(
                icon: Icons.error_outline,
                title: 'Could not load foods',
                message: food.error!,
              ),
            )
          else if (results.isEmpty)
            Expanded(
              child: EmptyState(
                icon: Icons.search_off,
                title: 'No results',
                message: food.hasSearchOrFilters
                    ? 'Try a different search or clear your filters.'
                    : 'Add a custom food with the + button above.',
                actionLabel:
                    food.hasSearchOrFilters ? 'Clear filters' : null,
                onAction: food.hasSearchOrFilters ? _clearFilters : null,
              ),
            )
          else
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: SearchFoodGrid.delegate,
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final item = results[index];
                  return CompactFoodCard(
                    food: item,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FoodDetailScreen(
                          foodId: item.id,
                          logDate: nav.pendingLogDate,
                        ),
                      ),
                    ),
                    onAdd: () => _quickAdd(context, item.id),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
