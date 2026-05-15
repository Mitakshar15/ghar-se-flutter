import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gharse_mobile/config/tokens.dart';
import 'package:gharse_mobile/data/repositories/capacity_repository.dart';
import 'package:gharse_mobile/domain/capacity.dart';
import 'package:intl/intl.dart';

/// MakerCalendarScreen — monthly grid of per-day capacity. Tap a day to
/// adjust cap / mark closed. Festival days have an emoji marker.
class MakerCalendarScreen extends ConsumerStatefulWidget {
  const MakerCalendarScreen({super.key});

  @override
  ConsumerState<MakerCalendarScreen> createState() =>
      _MakerCalendarScreenState();
}

class _MakerCalendarScreenState
    extends ConsumerState<MakerCalendarScreen> {
  late DateTime _month;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _month = DateTime(now.year, now.month);
  }

  void _prev() => setState(() {
        _month = DateTime(_month.year, _month.month - 1);
      });
  void _next() => setState(() {
        _month = DateTime(_month.year, _month.month + 1);
      });

  @override
  Widget build(BuildContext context) {
    final weeks = _weeksIn(_month);
    final monthData = ref.watch(capacityMonthProvider(
      (year: _month.year, month: _month.month),
    ));
    return Scaffold(
      backgroundColor: GsColors.canvas2,
      appBar: AppBar(
        backgroundColor: GsColors.canvas,
        surfaceTintColor: GsColors.canvas,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Capacity',
          style: TextStyle(
            color: GsColors.ink,
            fontSize: 18,
            fontWeight: FontWeight.w900,
          ),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(color: GsColors.line, height: 1, thickness: 1),
        ),
      ),
      body: monthData.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: GsColors.green),
        ),
        error: (e, _) => Center(child: Text('Could not load: $e')),
        data: (days) {
          // Index by day-of-month for fast lookup in the grid.
          final byDay = <int, CapacityDay>{
            for (final c in days) c.date.day: c,
          };
          return ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              _MonthHeader(month: _month, onPrev: _prev, onNext: _next),
              _WeekdayRow(),
              for (final w in weeks)
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: GsSpacing.md, vertical: 2),
                  child: Row(
                    children: [
                      for (final d in w)
                        Expanded(
                          child: d == null
                              ? const SizedBox(height: 64)
                              : _DayCell(
                                  date: d,
                                  capacity: byDay[d.day] ??
                                      CapacityDay(
                                        date: d,
                                        maxOrders: 12,
                                        bookedOrders: 0,
                                      ),
                                  onTap: () => _openSheet(
                                    d,
                                    byDay[d.day] ??
                                        CapacityDay(
                                          date: d,
                                          maxOrders: 12,
                                          bookedOrders: 0,
                                        ),
                                  ),
                                ),
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: GsSpacing.md),
              const _Legend(),
            ],
          );
        },
      ),
    );
  }

  void _openSheet(DateTime date, CapacityDay capacity) {
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        backgroundColor: GsColors.canvas,
        shape: const RoundedRectangleBorder(
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(GsRadius.xl)),
        ),
        builder: (_) => _CapacitySheet(date: date, capacity: capacity),
      ),
    );
  }

  /// Returns weeks-of-cells for the month. Each week is 7 nullable DateTimes
  /// (null for leading/trailing padding cells).
  List<List<DateTime?>> _weeksIn(DateTime month) {
    final first = DateTime(month.year, month.month);
    final daysInMonth = DateTime(month.year, month.month + 1, 0).day;
    final firstWeekday = first.weekday % 7; // make Sunday = 0
    final cells = <DateTime?>[];
    for (var i = 0; i < firstWeekday; i++) {
      cells.add(null);
    }
    for (var d = 1; d <= daysInMonth; d++) {
      cells.add(DateTime(month.year, month.month, d));
    }
    while (cells.length % 7 != 0) {
      cells.add(null);
    }
    final weeks = <List<DateTime?>>[];
    for (var i = 0; i < cells.length; i += 7) {
      weeks.add(cells.sublist(i, i + 7));
    }
    return weeks;
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Header
// ───────────────────────────────────────────────────────────────────────────

class _MonthHeader extends StatelessWidget {
  const _MonthHeader({
    required this.month,
    required this.onPrev,
    required this.onNext,
  });
  final DateTime month;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
          GsSpacing.lg, GsSpacing.md, GsSpacing.lg, GsSpacing.sm),
      child: Row(
        children: [
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: GsColors.canvas,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                side: const BorderSide(color: GsColors.line, width: 1.5),
              ),
            ),
            icon: const Icon(Icons.chevron_left),
            onPressed: onPrev,
          ),
          Expanded(
            child: Center(
              child: Text(
                DateFormat('MMMM yyyy').format(month),
                style: const TextStyle(
                  color: GsColors.ink,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          IconButton(
            style: IconButton.styleFrom(
              backgroundColor: GsColors.canvas,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(GsRadius.md),
                side: const BorderSide(color: GsColors.line, width: 1.5),
              ),
            ),
            icon: const Icon(Icons.chevron_right),
            onPressed: onNext,
          ),
        ],
      ),
    );
  }
}

class _WeekdayRow extends StatelessWidget {
  static const _labels = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: GsSpacing.md),
      child: Row(
        children: [
          for (final l in _labels)
            Expanded(
              child: Center(
                child: Text(
                  l,
                  style: const TextStyle(
                    color: GsColors.ink2,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Day cell
// ───────────────────────────────────────────────────────────────────────────

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.date,
    required this.capacity,
    required this.onTap,
  });
  final DateTime date;
  final CapacityDay capacity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final isToday = date.year == today.year &&
        date.month == today.month &&
        date.day == today.day;
    final tone = capacity.closed
        ? GsColors.canvas3
        : capacity.isFull
            ? GsColors.saffronLight
            : capacity.utilisation > 0.7
                ? GsColors.brassLight
                : GsColors.canvas;
    final stripe = capacity.closed
        ? GsColors.ink3
        : capacity.isFull
            ? GsColors.saffron
            : capacity.utilisation > 0.7
                ? GsColors.brassDark
                : GsColors.green;
    return Material(
      color: tone,
      borderRadius: BorderRadius.circular(GsRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(GsRadius.md),
        child: Container(
          height: 64,
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(GsRadius.md),
            border: Border.all(
              color: isToday ? GsColors.green : GsColors.lineSoft,
              width: isToday ? 1.8 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      color: capacity.closed
                          ? GsColors.ink3
                          : GsColors.ink,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  if (capacity.festivalEmoji.isNotEmpty)
                    Text(
                      capacity.festivalEmoji,
                      style: const TextStyle(fontSize: 12),
                    ),
                ],
              ),
              const Spacer(),
              if (capacity.closed)
                const Text(
                  'OFF',
                  style: TextStyle(
                    color: GsColors.ink3,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.6,
                  ),
                )
              else
                Text(
                  '${capacity.bookedOrders}/${capacity.maxOrders}',
                  style: TextStyle(
                    color: stripe,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Legend
// ───────────────────────────────────────────────────────────────────────────

class _Legend extends StatelessWidget {
  const _Legend();
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: GsSpacing.lg),
      child: Row(
        children: [
          _Swatch(color: GsColors.canvas, label: 'Available'),
          SizedBox(width: 8),
          _Swatch(color: GsColors.brassLight, label: 'Filling up'),
          SizedBox(width: 8),
          _Swatch(color: GsColors.saffronLight, label: 'Full'),
          SizedBox(width: 8),
          _Swatch(color: GsColors.canvas3, label: 'Closed'),
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.color, required this.label});
  final Color color;
  final String label;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: GsColors.line, width: 1.2),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            color: GsColors.ink2,
            fontSize: 10,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

// ───────────────────────────────────────────────────────────────────────────
// Adjust sheet
// ───────────────────────────────────────────────────────────────────────────

class _CapacitySheet extends ConsumerStatefulWidget {
  const _CapacitySheet({required this.date, required this.capacity});
  final DateTime date;
  final CapacityDay capacity;
  @override
  ConsumerState<_CapacitySheet> createState() => _CapacitySheetState();
}

class _CapacitySheetState extends ConsumerState<_CapacitySheet> {
  late int _max;
  late bool _closed;
  @override
  void initState() {
    super.initState();
    _max = widget.capacity.maxOrders;
    _closed = widget.capacity.closed;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(GsSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              DateFormat('EEEE, d MMMM').format(widget.date),
              style: const TextStyle(
                color: GsColors.ink,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${widget.capacity.bookedOrders} orders already booked',
              style: const TextStyle(
                color: GsColors.ink2,
                fontSize: GsType.sm,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (widget.capacity.festivalEmoji.isNotEmpty) ...[
              const SizedBox(height: GsSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: GsColors.saffronLight,
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(widget.capacity.festivalEmoji,
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 4),
                    Text(
                      widget.capacity.note.isEmpty
                          ? 'Festival day'
                          : widget.capacity.note,
                      style: const TextStyle(
                        color: GsColors.saffronDark,
                        fontSize: GsType.xs,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: GsSpacing.lg),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeThumbColor: GsColors.danger,
              value: _closed,
              onChanged: (v) => setState(() => _closed = v),
              title: const Text(
                'Take this day off',
                style: TextStyle(
                  color: GsColors.ink,
                  fontSize: GsType.md,
                  fontWeight: FontWeight.w900,
                ),
              ),
              subtitle: const Text(
                'No new orders accepted. Existing ones still need delivery.',
                style: TextStyle(color: GsColors.ink2, fontSize: GsType.xs),
              ),
            ),
            const Divider(color: GsColors.lineSoft),
            const SizedBox(height: GsSpacing.sm),
            const Text(
              'Max orders for the day',
              style: TextStyle(
                color: GsColors.ink2,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: GsSpacing.sm),
            Row(
              children: [
                IconButton.filledTonal(
                  onPressed: _closed || _max <= 0
                      ? null
                      : () => setState(() => _max -= 1),
                  icon: const Icon(Icons.remove),
                ),
                Expanded(
                  child: Center(
                    child: Text(
                      '$_max',
                      style: TextStyle(
                        color: _closed ? GsColors.ink3 : GsColors.ink,
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                IconButton.filledTonal(
                  onPressed:
                      _closed ? null : () => setState(() => _max += 1),
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
            const SizedBox(height: GsSpacing.lg),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: GsColors.green,
                minimumSize: const Size.fromHeight(GsSpacing.primaryTap),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(GsRadius.md),
                ),
                textStyle: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w900),
              ),
              onPressed: () async {
                final updated = widget.capacity.copyWith(
                  maxOrders: _max,
                  closed: _closed,
                );
                await ref
                    .read(capacityRepositoryProvider)
                    .updateDay(updated);
                ref.invalidate(capacityMonthProvider((
                  year: widget.date.year,
                  month: widget.date.month,
                )));
                if (!context.mounted) return;
                Navigator.of(context).pop();
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}
