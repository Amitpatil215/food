import 'package:flutter/material.dart';
import 'package:food/core/date_utils.dart';
import 'package:food/providers/date_provider.dart';
import 'package:food/theme/app_theme.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

/// Infinite horizontal date strip centered on today.
class DateStrip extends StatefulWidget {
  const DateStrip({super.key});

  static const _centerIndex = 10000;
  static const _itemWidth = 56.0;

  @override
  State<DateStrip> createState() => _DateStripState();
}

class _DateStripState extends State<DateStrip> {
  late final ScrollController _scroll;
  bool _scrolledToToday = false;

  @override
  void initState() {
    super.initState();
    _scroll = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToToday());
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  DateTime _dateForIndex(int index) {
    final offset = index - DateStrip._centerIndex;
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day + offset);
  }

  void _jumpToToday() {
    if (_scrolledToToday || !_scroll.hasClients) return;
    _scroll.jumpTo(DateStrip._centerIndex * DateStrip._itemWidth);
    _scrolledToToday = true;
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  bool _isToday(DateTime date) => _isSameDay(date, DateTime.now());

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<DateProvider>().selectedDate;
    final dayFmt = DateFormat('E');
    final dateFmt = DateFormat('d');

    return SizedBox(
      height: 72,
      child: ListView.builder(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        itemExtent: DateStrip._itemWidth,
        itemCount: 20001,
        itemBuilder: (context, index) {
          final date = _dateForIndex(index);
          final isSelected = _isSameDay(date, selected);
          final isToday = _isToday(date);

          return GestureDetector(
            onTap: () {
              context.read<DateProvider>().selectDate(date);
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  dayFmt.format(date),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 11,
                        color: isSelected ? AppColors.accent : AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: 6),
                Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? AppColors.accent
                        : isToday
                            ? AppColors.accent.withOpacity(0.2)
                            : Colors.transparent,
                    border: isToday && !isSelected
                        ? Border.all(color: AppColors.accent)
                        : null,
                  ),
                  child: Text(
                    dateFmt.format(date),
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Returns selected date from DateProvider as log key.
String selectedLogDateKey(BuildContext context) =>
    formatLogDate(context.read<DateProvider>().selectedDate);
