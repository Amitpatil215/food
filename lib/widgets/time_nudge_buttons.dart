import 'dart:async';

import 'package:flutter/material.dart';
import 'package:food/theme/app_theme.dart';

/// Tap ± once; long-press repeats every 120ms.
class TimeNudgeButtons extends StatefulWidget {
  const TimeNudgeButtons({
    super.key,
    required this.onUp,
    required this.onDown,
  });

  final VoidCallback onUp;
  final VoidCallback onDown;

  @override
  State<TimeNudgeButtons> createState() => _TimeNudgeButtonsState();
}

class _TimeNudgeButtonsState extends State<TimeNudgeButtons> {
  Timer? _repeat;

  @override
  void dispose() {
    _repeat?.cancel();
    super.dispose();
  }

  void _startRepeat(VoidCallback action) {
    action();
    _repeat?.cancel();
    _repeat = Timer.periodic(const Duration(milliseconds: 120), (_) => action());
  }

  void _stopRepeat() {
    _repeat?.cancel();
    _repeat = null;
  }

  Widget _button({required IconData icon, required VoidCallback action}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: action,
      onLongPressStart: (_) => _startRepeat(action),
      onLongPressEnd: (_) => _stopRepeat(),
      onLongPressCancel: _stopRepeat,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(icon: Icons.keyboard_arrow_up, action: widget.onUp),
        _button(icon: Icons.keyboard_arrow_down, action: widget.onDown),
      ],
    );
  }
}
