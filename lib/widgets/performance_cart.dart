import 'package:flutter/material.dart';

// Simple hand-drawn chart using a CustomPaint-free approach
// Using a visual bar representation to keep it simple
class PerformanceChart extends StatelessWidget {
  const PerformanceChart({super.key});

  final List<Map<String, dynamic>> data = const [
    {'year': '2015', 'pending': 20, 'done': 15},
    {'year': '2016', 'pending': 35, 'done': 25},
    {'year': '2017', 'pending': 28, 'done': 40},
    {'year': '2018', 'pending': 45, 'done': 30},
    {'year': '2019', 'pending': 55, 'done': 48},
    {'year': '2020', 'pending': 30, 'done': 35},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row
          Row(
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Over All Performance',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    'The Years',
                    style: TextStyle(color: Color(0xFF8B8FA8), fontSize: 12),
                  ),
                ],
              ),
              const Spacer(),
              // Legend
              _buildLegend(const Color(0xFF4A6FFF), 'Pending'),
              const SizedBox(width: 12),
              _buildLegend(const Color(0xFF9B59B6), 'Project Done'),
            ],
          ),

          const SizedBox(height: 20),

          // Chart bars
          // SizedBox(
          //   height: 120,
          //   child: Row(
          //     crossAxisAlignment: CrossAxisAlignment.end,
          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //     children: data.map((d) => _buildBarGroup(d)).toList(),
          //   ),
          // ),
          const SizedBox(height: 8),

          // Year labels
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: data
                .map(
                  (d) => Text(
                    d['year'],
                    style: const TextStyle(
                      color: Color(0xFF8B8FA8),
                      fontSize: 10,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildLegend(Color color, String label) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(color: Color(0xFF8B8FA8), fontSize: 11),
        ),
      ],
    );
  }

  Widget _buildBarGroup(Map<String, dynamic> d) {
    // Max value for scaling
    const maxVal = 60.0;
    const maxHeight = 100.0;

    double pendingH = (d['pending'] / maxVal) * maxHeight;
    double doneH = (d['done'] / maxVal) * maxHeight;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // Pending bar
        Container(
          width: 14,
          height: pendingH,
          decoration: BoxDecoration(
            color: const Color(0xFF4A6FFF),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 4),
        // Done bar
        Container(
          width: 14,
          height: doneH,
          decoration: BoxDecoration(
            color: const Color(0xFF9B59B6),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }
}
