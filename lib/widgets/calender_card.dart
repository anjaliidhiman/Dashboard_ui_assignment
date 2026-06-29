import 'package:flutter/material.dart';

class CalendarPanel extends StatefulWidget {
  const CalendarPanel({super.key});

  @override
  State<CalendarPanel> createState() => _CalendarPanelState();
}

class _CalendarPanelState extends State<CalendarPanel> {
  int selectedDay = 30;
  int currentMonth = 10; // October
  int currentYear = 2023;

  // Days in October 2023 and starting weekday (Sunday = 0)
  final int daysInMonth = 31;
  final int startWeekday = 0; // Oct 1, 2023 = Sunday

  final List<String> weekDays = ['Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa', 'Su'];
  final List<String> months = [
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Month + Year selectors
          Row(
            children: [
              _buildSelector(months[currentMonth - 1]),
              const SizedBox(width: 8),
              _buildSelector('$currentYear'),
            ],
          ),

          const SizedBox(height: 12),

          // Weekday headers
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: weekDays
                .map(
                  (d) => SizedBox(
                    width: 28,
                    child: Center(
                      child: Text(
                        d,
                        style: const TextStyle(
                          color: Color(0xFF8B8FA8),
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),

          // const SizedBox(height: 8),

          // Calendar grid
          _buildCalendarGrid(),
        ],
      ),
    );
  }

  Widget _buildSelector(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF0F1117),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 11),
          ),
          const SizedBox(width: 4),
          const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF8B8FA8),
            size: 14,
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarGrid() {
    // Build list of day cells
    // startWeekday=0 means first day is Sunday which is column index 6 in Mo-Su grid
    // Adjust offset: Mo=0, Tu=1...Su=6
    // Oct 1 2023 is Sunday -> index 6
    int offset = 6; // Sunday is last column in Mo-Su layout

    List<Widget> cells = [];

    // Empty cells before day 1
    for (int i = 0; i < offset; i++) {
      cells.add(const SizedBox(width: 28, height: 28));
    }

    // Day cells
    for (int day = 1; day <= daysInMonth; day++) {
      final bool isSelected = day == selectedDay;
      cells.add(
        GestureDetector(
          onTap: () => setState(() => selectedDay = day),
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF4A6FFF) : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Center(
              child: Text(
                '$day',
                style: TextStyle(
                  color: isSelected ? Colors.white : const Color(0xFF8B8FA8),
                  fontSize: 10,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ),
          ),
        ),
      );
    }

    // Build rows of 7
    List<Widget> rows = [];
    for (int i = 0; i < cells.length; i += 7) {
      int end = (i + 7 < cells.length) ? i + 7 : cells.length;
      List<Widget> rowCells = cells.sublist(i, end);
      // Pad last row
      while (rowCells.length < 7) {
        rowCells.add(const SizedBox(width: 28, height: 28));
      }
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: rowCells,
          ),
        ),
      );
    }

    return Column(children: rows);
  }
}
