import 'package:flutter/material.dart';

class MobileCreatorsCard extends StatelessWidget {
  const MobileCreatorsCard({super.key});

  final List<Map<String, dynamic>> creators = const [
    {'name': '@maddison_c21', 'artworks': 9821, 'rating': 0.9},
    {'name': '@karlwi1902', 'artworks': 7032, 'rating': 0.7},
    {'name': '@maddison_c21', 'artworks': 9821, 'rating': 0.6},
    {'name': '@maddison_c21', 'artworks': 9821, 'rating': 0.9},
    {'name': '@karlwi1902', 'artworks': 7032, 'rating': 0.7},
    {'name': '@maddison_c21', 'artworks': 9821, 'rating': 0.6},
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
          // Title
          const Text(
            'Top Creators',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 10),

          // Column headers
          const Row(
            children: [
              Expanded(
                flex: 3,
                child: Text(
                  'Name',
                  style: TextStyle(color: Color(0xFF8B8FA8), fontSize: 11),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Artworks',
                  style: TextStyle(color: Color(0xFF8B8FA8), fontSize: 11),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  'Rating',
                  style: TextStyle(color: Color(0xFF8B8FA8), fontSize: 11),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Creator rows
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: creators.length,
            itemBuilder: (context, index) {
              return creatorRow(creators[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget creatorRow(Map<String, dynamic> creator) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // Avatar + name
          Expanded(
            flex: 3,
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFF4A6FFF),
                  child: Icon(Icons.person, color: Colors.white, size: 14),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    creator['name'],
                    style: const TextStyle(color: Colors.white, fontSize: 11),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // Artwork count
          Expanded(
            flex: 2,
            child: Text(
              '${creator['artworks']}',
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ),

          // Rating bar
          Expanded(
            flex: 2,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: creator['rating'],
                backgroundColor: const Color(0xFF0F1117),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF4A6FFF),
                ),
                minHeight: 6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
