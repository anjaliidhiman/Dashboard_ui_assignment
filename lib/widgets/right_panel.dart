import 'package:dashboard_assignment/core/theme/app_colors.dart';
import 'package:dashboard_assignment/widgets/birthday_card.dart';
import 'package:dashboard_assignment/widgets/calender_card.dart';
import 'package:flutter/material.dart';

class RightPanel extends StatelessWidget {
  const RightPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkestBlue,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Container(
            height: 230,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),

            child: CalendarPanel(),
          ),

          const SizedBox(height: 15),

          Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(20),
            ),

            child: BirthdayCard(
              title: 'Todays Birthday',
              count: 2,
              buttonLabel: 'Birthday Wishing',
              icon: Icons.girl,
            ),
          ),

          const SizedBox(height: 15),
          Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(20),
            ),

            child: BirthdayCard(
              title: 'Annivaersary',
              count: 1,
              buttonLabel: 'Anniversary Wishing',
              icon: Icons.girl,
            ),
          ),
        ],
      ),
    );
  }
}
// class RightPanel extends StatelessWidget {
//   const RightPanel({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: AppColors.darkestBlue,
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: [
//           Container(
//             height: 230,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(20),
//             ),

//             child: CalendarPanel(),
//           ),

//           const SizedBox(height: 15),

//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.deepPurple,
//                 borderRadius: BorderRadius.circular(20),
//               ),

//               child: BirthdayCard(
//                 title: 'Todays Birthday',
//                 count: 2,
//                 buttonLabel: 'Birthday Wishing',
//                 icon: Icons.girl,
//               ),
//             ),
//           ),

//           const SizedBox(height: 15),
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 color: Colors.deepPurple,
//                 borderRadius: BorderRadius.circular(20),
//               ),

//               child: BirthdayCard(
//                 title: 'Annivaersary',
//                 count: 1,
//                 buttonLabel: 'Anniversary Wishing',
//                 icon: Icons.girl,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
