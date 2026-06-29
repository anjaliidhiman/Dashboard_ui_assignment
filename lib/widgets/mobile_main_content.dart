import 'package:dashboard_assignment/widgets/creater_card.dart';
import 'package:dashboard_assignment/widgets/mobile_creater_card.dart';
import 'package:dashboard_assignment/widgets/mobile_project_card.dart';
import 'package:dashboard_assignment/widgets/project_card.dart';
import 'package:dashboard_assignment/widgets/tablet_banner_card.dart';
import 'package:flutter/material.dart';

class MobileMainContent extends StatelessWidget {
  const MobileMainContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          TabletBannerCard(),
          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: MobileProjectCard(),
          ),
          const SizedBox(height: 8),
          // Creators card
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: const MobileCreatorsCard(),
          ),
        ],
      ),
    );
  }
}
