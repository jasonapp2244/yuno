import 'package:flutter/material.dart';
import 'package:yuno/core/constants/app_color.dart';
import 'package:yuno/widgets/button.dart';

class BookReservationView extends StatefulWidget {
  const BookReservationView({super.key});

  @override
  State<BookReservationView> createState() => _BookReservationViewState();
}

class _BookReservationViewState extends State<BookReservationView> {
  DateTime _displayMonth;
  DateTime? _selectedDate;
  String? _selectedTime;
  int _numberOfPeople = 1;
  int _durationMinutes = 30;

  static const List<String> _weekdays = [
    'Sun',
    'Mon',
    'Tue',
    'Wed',
    'Thr',
    'Fri',
    'Sat',
  ];

  static final List<String> _timeSlots = [
    '11:00 AM',
    '11:30 AM',
    '12:00 PM',
    '12:30 PM',
    '1:00 PM',
    '1:30 PM',
    '2:00 PM',
    '2:30 PM',
    '3:00 PM',
    '3:30 PM',
    '4:00 PM',
    '4:30 PM',
    '5:00 PM',
    '5:30 PM',
    '6:00 PM',
  ];

  static const List<int> _durationOptions = [30, 60, 90, 120];

  _BookReservationViewState() : _displayMonth = DateTime(2026, 1);

  List<DateTime?> _getCalendarDays() {
    final year = _displayMonth.year;
    final month = _displayMonth.month;
    final first = DateTime(year, month, 1);
    final last = DateTime(year, month + 1, 0);
    // Sunday = 0, Monday = 1, ... (Dart weekday: Mon=1, Sun=7)
    final firstWeekday = first.weekday % 7;
    final daysInMonth = last.day;
    final totalCells = firstWeekday + daysInMonth;
    final rows = (totalCells / 7).ceil();
    final total = rows * 7;
    final list = <DateTime?>[];
    for (var i = 0; i < total; i++) {
      if (i < firstWeekday) {
        final prevMonth = month == 1 ? 12 : month - 1;
        final prevYear = month == 1 ? year - 1 : year;
        final prevLast = DateTime(prevYear, prevMonth + 1, 0).day;
        list.add(
          DateTime(prevYear, prevMonth, prevLast - (firstWeekday - 1 - i)),
        );
      } else if (i < firstWeekday + daysInMonth) {
        list.add(DateTime(year, month, i - firstWeekday + 1));
      } else {
        final nextDay = i - firstWeekday - daysInMonth + 1;
        final nextMonth = month == 12 ? 1 : month + 1;
        final nextYear = month == 12 ? year + 1 : year;
        list.add(DateTime(nextYear, nextMonth, nextDay));
      }
    }
    return list;
  }

  bool _isCurrentMonth(DateTime d) {
    return d.year == _displayMonth.year && d.month == _displayMonth.month;
  }

  bool _isSelected(DateTime d) {
    return _selectedDate != null &&
        d.year == _selectedDate!.year &&
        d.month == _selectedDate!.month &&
        d.day == _selectedDate!.day;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.chevron_left, size: 28, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Book a Reservation',
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w700,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCalendarCard(),
              const SizedBox(height: 24),
              _buildTimeSlots(),
              const SizedBox(height: 24),
              _buildLabel('Numbers of people'),
              const SizedBox(height: 8),
              _buildStepper(
                value: _numberOfPeople,
                format: (v) => v.toString().padLeft(2, '0'),
                min: 1,
                max: 20,
                onChanged: (v) => setState(() => _numberOfPeople = v),
              ),
              const SizedBox(height: 20),
              _buildLabel('Select Duration'),
              const SizedBox(height: 8),
              _buildDurationStepper(),
              const SizedBox(height: 32),
              Button(
                label: 'CONFIRM BOOKING',
                onPressed: _onConfirmBooking,
                backgroundColor: AppColor.primary,
                textColor: AppColor.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendarCard() {
    final monthLabel =
        '${_monthName(_displayMonth.month)} ${_displayMonth.year}';
    final days = _getCalendarDays();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: const Icon(Icons.chevron_left, size: 24),
                onPressed: () {
                  setState(() {
                    _displayMonth = DateTime(
                      _displayMonth.year,
                      _displayMonth.month - 1,
                    );
                  });
                },
              ),
              Text(
                monthLabel,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.chevron_right, size: 24),
                onPressed: () {
                  setState(() {
                    _displayMonth = DateTime(
                      _displayMonth.year,
                      _displayMonth.month + 1,
                    );
                  });
                },
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _weekdays
                .map(
                  (d) => SizedBox(
                    width: 36,
                    child: Text(
                      d,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 8),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.2,
              mainAxisSpacing: 4,
              crossAxisSpacing: 4,
            ),
            itemCount: days.length,
            itemBuilder: (context, index) {
              final d = days[index]!;
              final isCurrent = _isCurrentMonth(d);
              final isSelected = _isSelected(d);
              return GestureDetector(
                onTap: () => setState(() => _selectedDate = d),
                child: Center(
                  child: Text(
                    d.day.toString().padLeft(2, '0'),
                    style: TextStyle(
                      color: isCurrent ? Colors.black : Colors.grey.shade600,
                      fontSize: 14,
                      fontFamily: 'Inter',
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTimeSlots() {
    const columnCount = 2;
    final length = _timeSlots.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < length; i += columnCount) ...[
          if (i > 0) const SizedBox(height: 10),
          Row(
            children: [
              for (var col = 0; col < columnCount; col++) ...[
                if (col > 0) const SizedBox(width: 10),
                Expanded(
                  child: (i + col < length)
                      ? _buildTimeChip(_timeSlots[i + col])
                      : const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildTimeChip(String time) {
    final isSelected = _selectedTime == time;
    return GestureDetector(
      onTap: () => setState(() => _selectedTime = time),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? Border.all(color: AppColor.textSecondary, width: 2)
              : null,
        ),
        child: Center(
          child: Text(
            time,
            style: TextStyle(
              color: isSelected ? AppColor.textPrimary : Colors.grey.shade600,
              fontSize: 14,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.black,
        fontSize: 16,
        fontFamily: 'Inter',
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
      ),
    );
  }

  Widget _buildStepper({
    required int value,
    required String Function(int) format,
    required int min,
    required int max,
    required ValueChanged<int> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.remove, color: Colors.black),
            onPressed: value > min ? () => onChanged(value - 1) : null,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          ),
          Text(
            format(value),
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black),
            onPressed: value < max ? () => onChanged(value + 1) : null,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          ),
        ],
      ),
    );
  }

  Widget _buildDurationStepper() {
    final index = _durationOptions.indexOf(_durationMinutes);
    final prev = index > 0 ? _durationOptions[index - 1] : null;
    final next = index < _durationOptions.length - 1 && index >= 0
        ? _durationOptions[index + 1]
        : null;
    if (index < 0) {
      return _buildStepper(
        value: _durationMinutes,
        format: (v) => '$v min',
        min: 30,
        max: 120,
        onChanged: (v) => setState(() => _durationMinutes = v),
      );
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.remove, color: Colors.black),
            onPressed: prev != null
                ? () => setState(() => _durationMinutes = prev)
                : null,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          ),
          Text(
            '$_durationMinutes min',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontFamily: 'Inter',
              fontWeight: FontWeight.w600,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add, color: Colors.black),
            onPressed: next != null
                ? () => setState(() => _durationMinutes = next)
                : null,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
          ),
        ],
      ),
    );
  }

  void _onConfirmBooking() {
    if (_selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a date and time slot')),
      );
      return;
    }
    _showReservationConfirmedDialog();
  }

  void _showReservationConfirmedDialog() {
    showDialog(
      context: context,
      barrierColor: Colors.black54,
      barrierDismissible: false,
      builder: (context) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 32),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.thumb_up_rounded,
                size: 64,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 20),
              const Text(
                'Reservation Confirmed',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 22,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Your reservation has been successfully booked. We've saved your spot and sent the details to your email.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: Material(
                  color: AppColor.primary,
                  borderRadius: BorderRadius.circular(30),
                  child: InkWell(
                    onTap: () => Navigator.of(context).pop(),
                    borderRadius: BorderRadius.circular(30),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text(
                        'CLOSE',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _monthName(int month) {
    const names = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return names[month - 1];
  }
}
