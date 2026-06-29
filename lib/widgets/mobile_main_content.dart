import 'package:dashboard_assignment/widgets/banner_card.dart';
import 'package:dashboard_assignment/widgets/creater_card.dart';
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
          // Banner — takes top third
          const Expanded(flex: 2, child: TabletBannerCard()),
          const SizedBox(height: 8),
          // Project card — fixed height on mobile
          Expanded(
            flex: 3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: const ProjectCard(),
            ),
          ),
          const SizedBox(height: 8),
          // Creators card
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: const CreatorsCard(),
            ),
          ),
        ],
      ),
    );
  }
}
