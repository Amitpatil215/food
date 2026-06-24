/// Visual slot for the WHO sugar spoon row (6 tsp daily reference).
enum SugarSpoonSlotKind { empty, partial, full }

class SugarSpoonSlot {
  const SugarSpoonSlot({
    required this.kind,
    required this.isExcess,
    this.fill = 0,
  });

  final SugarSpoonSlotKind kind;
  final bool isExcess;
  final double fill;
}

/// Builds green (permissible) + empty + red (over limit) spoon slots.
List<SugarSpoonSlot> layoutSugarSpoons(
  double tsp, {
  double limitTsp = 6,
}) {
  final slots = <SugarSpoonSlot>[];
  final permissible = tsp.clamp(0, limitTsp);
  final excess = tsp > limitTsp ? tsp - limitTsp : 0.0;

  final greenFull = permissible.floor();
  final greenFrac = permissible - greenFull;

  for (var i = 0; i < greenFull; i++) {
    slots.add(const SugarSpoonSlot(
      kind: SugarSpoonSlotKind.full,
      isExcess: false,
      fill: 1,
    ));
  }
  if (greenFrac >= 0.05) {
    slots.add(SugarSpoonSlot(
      kind: SugarSpoonSlotKind.partial,
      isExcess: false,
      fill: greenFrac.toDouble(),
    ));
  }

  final greenSlots = greenFull + (greenFrac >= 0.05 ? 1 : 0);
  final emptyCount = (limitTsp - greenSlots).floor();
  for (var i = 0; i < emptyCount; i++) {
    slots.add(const SugarSpoonSlot(
      kind: SugarSpoonSlotKind.empty,
      isExcess: false,
    ));
  }

  final redFull = excess.floor();
  final redFrac = excess - redFull;
  for (var i = 0; i < redFull; i++) {
    slots.add(const SugarSpoonSlot(
      kind: SugarSpoonSlotKind.full,
      isExcess: true,
      fill: 1,
    ));
  }
  if (redFrac >= 0.05) {
    slots.add(SugarSpoonSlot(
      kind: SugarSpoonSlotKind.partial,
      isExcess: true,
      fill: redFrac.toDouble(),
    ));
  }

  return slots;
}
