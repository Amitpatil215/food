import 'package:flutter/material.dart';
import 'package:food/features/add_food/add_food_screen.dart';
import 'package:food/features/food_detail/food_detail_screen.dart';
import 'package:food/providers/food_provider.dart';
import 'package:food/providers/log_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/filter_chip_row.dart';
import 'package:food/widgets/food_grid_tile.dart';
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

  Future<void> _quickAdd(BuildContext context, String foodId) async {
    final log = context.read<LogProvider>();
    final food = context.read<FoodProvider>();
    final item = food.getById(foodId);
    if (item == null) return;

    await log.addLog(foodItemId: foodId, date: DateTime.now());
    await food.refresh();

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Added ${item.name} to today')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final food = context.watch<FoodProvider>();
    final results = food.filteredFoods;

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
              '${results.length} result${results.length == 1 ? '' : 's'}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          if (food.isLoading)
            const Expanded(
              child: Center(
                child: CircularProgressIndicator(color: AppColors.accent),
              ),
            )
          else if (food.error != null)
            Expanded(child: Center(child: Text(food.error!)))
          else if (results.isEmpty)
            Expanded(
              child: Center(
                child: Text(
                  'No results',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            )
          else
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.68,
                ),
                itemCount: results.length,
                itemBuilder: (context, index) {
                  final item = results[index];
                  return FoodGridTile(
                    food: item,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FoodDetailScreen(foodId: item.id),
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
