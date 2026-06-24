import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/nutrition_utils.dart';

void main() {
  test('sugarToTsp converts grams to teaspoons', () {
    expect(sugarToTsp(8), 2);
    expect(formatTsp(6), '1.5');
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
