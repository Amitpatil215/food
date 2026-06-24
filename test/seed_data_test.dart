import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('foods.json has 300+ items with bundled images', () {
    final file = File('assets/data/foods.json');
    expect(file.existsSync(), isTrue);

    final data = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
    final version = data['version'] as int;
    final foods = data['foods'] as List<dynamic>;

    expect(version, greaterThanOrEqualTo(2));
    expect(foods.length, greaterThanOrEqualTo(300));

    final ids = <String>{};
    for (final raw in foods) {
      final food = raw as Map<String, dynamic>;
      final id = food['id'] as String;
      expect(ids.add(id), isTrue, reason: 'duplicate id: $id');

      final image = food['imageAsset'] as String;
      expect(
        File(image).existsSync(),
        isTrue,
        reason: 'missing image for $id: $image',
      );

      expect(food['name'], isNotEmpty);
      expect(food['kcalPer100g'], isA<num>());
      expect(food['defaultPortionG'], isA<num>());
    }

    final supplementIds = foods
        .map((f) => (f as Map)['id'] as String)
        .where((id) => id.contains('tablet'))
        .toList();
    expect(supplementIds, containsAll(['vitamin-b12-tablet', 'biotin-tablet']));
  });
}
