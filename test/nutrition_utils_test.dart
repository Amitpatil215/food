import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/nutrition_utils.dart';
import 'package:food/core/sugar_spoon_layout.dart';

void main() {
  test('sugarToTsp converts grams to teaspoons', () {
    expect(sugarToTsp(8), 2);
    expect(formatTsp(6), '1.5');
  });

  test('layoutSugarSpoons fills partial and empty within limit', () {
    final slots = layoutSugarSpoons(1.5);
    expect(slots.where((s) => s.kind == SugarSpoonSlotKind.full && !s.isExcess).length, 1);
    expect(slots.where((s) => s.kind == SugarSpoonSlotKind.partial && !s.isExcess).length, 1);
    expect(slots.where((s) => s.kind == SugarSpoonSlotKind.empty).length, 4);
  });

  test('layoutSugarSpoons adds red spoons over WHO limit', () {
    final slots = layoutSugarSpoons(8);
    expect(slots.where((s) => !s.isExcess && s.kind != SugarSpoonSlotKind.empty).length, 6);
    expect(slots.where((s) => s.isExcess && s.kind == SugarSpoonSlotKind.full).length, 2);
  });

  test('bodyVerdict classifies surplus levels', () {
    expect(bodyVerdict(-300), BodyVerdict.deficit);
    expect(bodyVerdict(100), BodyVerdict.maintaining);
    expect(bodyVerdict(300), BodyVerdict.slightSurplus);
    expect(bodyVerdict(600), BodyVerdict.surplus);
  });

  test('portion stepper respects min and snap', () {
    expect(PortionRules.stepDown(50), PortionRules.minG);
    expect(PortionRules.stepUp(80), 100);
  });
}
