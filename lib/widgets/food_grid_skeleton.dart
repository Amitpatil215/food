import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/skeleton_box.dart';

/// 2-column grid placeholder while foods load.
class FoodGridSkeleton extends StatelessWidget {
  const FoodGridSkeleton({super.key, this.itemCount = 6});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.68,
      ),
      itemCount: itemCount,
      itemBuilder: (_, __) => const _FoodTileSkeleton(),
    );
  }
}

class _FoodTileSkeleton extends StatelessWidget {
  const _FoodTileSkeleton();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Expanded(
            child: SkeletonBox(
              width: double.infinity,
              height: double.infinity,
              borderRadius: 0,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SkeletonBox(width: 120, height: 14),
                SizedBox(height: 8),
                SkeletonBox(width: 64, height: 12),
                SizedBox(height: 6),
                SkeletonBox(width: 96, height: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Home macro card placeholder.
class MacroCardSkeleton extends StatelessWidget {
  const MacroCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SkeletonBox(width: 80, height: 12),
              SizedBox(height: 16),
              SkeletonBox(width: 100, height: 32),
              SizedBox(height: 12),
              SkeletonBox(width: double.infinity, height: 8, borderRadius: 4),
            ],
          ),
        ),
      ),
    );
  }
}

/// Plan daily macro row placeholder.
class MacroTileRowSkeleton extends StatelessWidget {
  const MacroTileRowSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: List.generate(
          4,
          (i) => Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
              child: const SkeletonBox(height: 64, borderRadius: AppTheme.cardRadius),
            ),
          ),
        ),
      ),
    );
  }
}
