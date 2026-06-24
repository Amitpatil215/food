import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/skeleton_box.dart';

/// 2-column grid placeholder while foods load.
class FoodGridSkeleton extends StatelessWidget {
  const FoodGridSkeleton({
    super.key,
    this.itemCount = 6,
    this.crossAxisCount = 2,
  });

  final int itemCount;
  final int crossAxisCount;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: crossAxisCount >= 3 ? 0.72 : 0.68,
      ),
      itemCount: itemCount,
      itemBuilder: (_, __) => const _FoodTileSkeleton(compact: false),
    );
  }
}

class _FoodTileSkeleton extends StatelessWidget {
  const _FoodTileSkeleton({this.compact = true});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(
            width: double.infinity,
            height: compact ? 100 : double.infinity,
            borderRadius: 0,
          ),
          Padding(
            padding: EdgeInsets.all(compact ? 8 : 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(width: compact ? 72 : 120, height: compact ? 12 : 14),
                SizedBox(height: compact ? 6 : 8),
                SkeletonBox(width: compact ? 48 : 64, height: 12),
                if (compact) ...[
                  const SizedBox(height: 4),
                  const SkeletonBox(width: 80, height: 10),
                ],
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
