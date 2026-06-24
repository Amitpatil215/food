import 'package:flutter/material.dart';

/// Footer on enriched insight cards.
class InsightDisclaimer extends StatelessWidget {
  const InsightDisclaimer({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Estimates for awareness, not medical advice.',
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontSize: 10,
            fontStyle: FontStyle.italic,
          ),
    );
  }
}
