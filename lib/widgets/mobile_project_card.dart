import 'package:dashboard_assignment/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class MobileProjectCard extends StatelessWidget {
  const MobileProjectCard({super.key});

  final List<Map<String, String>> projects = const [
    {
      'title': 'Technology behind the Blockchain',
      'subtitle': 'Project #1 • See project details',
    },
    {
      'title': 'Technology behind the Blockchain',
      'subtitle': 'Project #1 • See project details',
    },
    {
      'title': 'Technology behind the Blockchain',
      'subtitle': 'Project #1 • See project details',
    },
    {
      'title': 'Technology behind the Blockchain',
      'subtitle': 'Project #1 • See project details',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.darkestBlue,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section title
          const Text(
            'All Projects',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 13),

          ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: projects.length,
            itemBuilder: (context, index) {
              return projectItem(projects[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget projectItem(Map<String, String> project) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.darkBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          // Thumbnail placeholder
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF4A6FFF).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.image_outlined,
              color: Color(0xFF4A6FFF),
              size: 20,
            ),
          ),

          const SizedBox(width: 10),

          // Title + subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project['title']!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 3),
                Text(
                  project['subtitle']!,
                  style: const TextStyle(
                    color: Color(0xFF8B8FA8),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          // Edit icon
          const Icon(Icons.edit_outlined, color: Color(0xFF8B8FA8), size: 16),
        ],
      ),
    );
  }
}
