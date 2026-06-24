import 'package:flutter/material.dart';
import 'package:food/core/food_education.dart';
import 'package:food/features/home/widgets/education_card.dart';
import 'package:food/theme/app_theme.dart';
import 'package:food/widgets/skeleton_box.dart';

/// Daily-rotating carousel of Indian food education cards.
class FoodEducationCarousel extends StatefulWidget {
  const FoodEducationCarousel({super.key});

  @override
  State<FoodEducationCarousel> createState() => _FoodEducationCarouselState();
}

class _FoodEducationCarouselState extends State<FoodEducationCarousel> {
  static const _cardWidth = 292.0;
  static const _cardHeight = 220.0;

  final _controller = PageController(viewportFraction: 0.88);
  int _page = 0;
  late final List<FoodEducationCard> _cards;

  @override
  void initState() {
    super.initState();
    _cards = dailyEducationCards(DateTime.now());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Eat mindfully',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 2),
              Text(
                'Portions, pairings & what your body needs',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        SizedBox(
          height: _cardHeight,
          child: PageView.builder(
            controller: _controller,
            padEnds: false,
            itemCount: _cards.length,
            onPageChanged: (i) => setState(() => _page = i),
            itemBuilder: (_, i) => Padding(
              padding: EdgeInsets.only(
                left: i == 0 ? 16 : 6,
                right: i == _cards.length - 1 ? 16 : 6,
              ),
              child: SizedBox(
                width: _cardWidth,
                height: _cardHeight,
                child: EducationCard(card: _cards[i]),
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            '${_page + 1} / ${_cards.length}',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                ),
          ),
        ),
      ],
    );
  }
}

class EducationCarouselSkeleton extends StatelessWidget {
  const EducationCarouselSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: SkeletonBox(width: 140, height: 18, borderRadius: 6),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SkeletonBox(
            width: double.infinity,
            height: 220,
            borderRadius: AppTheme.cardRadius,
          ),
        ),
      ],
    );
  }
}
