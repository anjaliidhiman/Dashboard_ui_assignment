import 'package:dashboard_assignment/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class BirthdayCard extends StatelessWidget {
  final String title;
  final int count;
  final String buttonLabel;
  final IconData icon;

  BirthdayCard({
    super.key,
    required this.title,
    required this.count,
    required this.buttonLabel,
    required this.icon,
  });

  List<String> avatarList = [
    'https://t4.ftcdn.net/jpg/11/66/06/77/360_F_1166067709_2SooAuPWXp20XkGev7oOT7nuK1VThCsN.jpg',
    'https://png.pngtree.com/png-clipart/20241127/original/pngtree-creative-boys-avatar-png-image_17327785.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D2E),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title row with star icons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              const Icon(Icons.star, color: Color(0xFFFFD700), size: 14),

              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const Icon(Icons.star, color: Color(0xFFFFD700), size: 14),
            ],
          ),

          const SizedBox(height: 10),

          // Avatar row (placeholder avatars)
          // Row(
          //   children: List.generate(
          //     count > 3 ? 3 : count,
          //     (i) => Padding(
          //       padding: const EdgeInsets.only(right: 6),
          //       child: CircleAvatar(
          //         radius: 18,
          //         backgroundColor: [
          //           const Color(0xFF4A6FFF),
          //           const Color(0xFF9B59B6),
          //           const Color(0xFF2ECC71),
          //         ][i % 3],
          //         child: ClipRRect(
          //           borderRadius: BorderRadiusGeometry.circular(18),
          //           child: Image.network(),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              separatorBuilder: (context, index) => SizedBox(width: 10),
              scrollDirection: Axis.horizontal,
              itemCount: avatarList.length > 4 ? 4 : avatarList.length,
              itemBuilder: (context, index) {
                return CircleAvatar(
                  radius: 18,

                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(18),
                    child: Image.network(avatarList[index]),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 10),

          // Total count row
          Row(
            children: [
              const Text(
                'Total - ',
                style: TextStyle(color: Color(0xFF8B8FA8), fontSize: 12),
              ),
              const SizedBox(width: 8),
              Text(
                avatarList.length.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Wishing button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.send_outlined, size: 14),
              label: Text(buttonLabel, style: const TextStyle(fontSize: 11)),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.white,
                side: const BorderSide(color: Colors.white),
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
