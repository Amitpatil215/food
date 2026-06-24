import 'package:flutter_test/flutter_test.dart';
import 'package:food/core/timeline_utils.dart';

void main() {
  test('shiftLogTime moves by delta within day', () {
    final day = DateTime(2025, 6, 24);
    final at = DateTime(2025, 6, 24, 10, 0);
    final later = shiftLogTime(at, 15, day);
    expect(later, DateTime(2025, 6, 24, 10, 15));
  });

  test('shiftLogTime clamps to day bounds', () {
    final day = DateTime(2025, 6, 24);
    final at = DateTime(2025, 6, 24, 23, 50);
    expect(shiftLogTime(at, 30, day), DateTime(2025, 6, 24, 23, 59));
    expect(
      shiftLogTime(DateTime(2025, 6, 24, 0, 5), -30, day),
      DateTime(2025, 6, 24),
    );
  });
}
