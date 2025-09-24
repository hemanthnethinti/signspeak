import 'package:flutter/material.dart';

class LearningItem {
  final IconData icon;
  final String title;
  final double progress;
  final Color color;

  const LearningItem({
    required this.icon,
    required this.title,
    required this.progress,
    required this.color,
  });
}

class LearningScreen extends StatelessWidget {
  final List<LearningItem> learningItems = const [
    LearningItem(
      icon: Icons.pan_tool_rounded,
      title: "Basic Signs",
      progress: 0.8,
      color: Color(0xFF72B6EF),
    ),
    LearningItem(
      icon: Icons.chat_bubble_rounded,
      title: "Common Phrases",
      progress: 0.4,
      color: Color(0xFFF9A826),
    ),
    LearningItem(
      icon: Icons.warning_amber_rounded,
      title: "Emergency Signs",
      progress: 0.25,
      color: Color(0xFFF46C5B),
    ),
    LearningItem(
      icon: Icons.people_alt_rounded,
      title: "Daily Conversations",
      progress: 0.55,
      color: Color(0xFF837DF5),
    ),
  ];

  const LearningScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EE),
      appBar: AppBar(
        title: const Text(
          "Learning",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFDFF4C3),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: const [
                      Icon(Icons.local_fire_department, color: Color(0xFF80C72F), size: 20),
                      SizedBox(width: 5),
                      Text(
                        "1 day streak",
                        style: TextStyle(
                          color: Color(0xFF4A7C18),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 18,
                crossAxisSpacing: 18,
                childAspectRatio: 0.98,
                children: learningItems
                    .map((item) => LearningCard(item: item))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LearningCard extends StatelessWidget {
  final LearningItem item;

  const LearningCard({required this.item, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: item.color.withOpacity(0.21),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            backgroundColor: item.color.withOpacity(0.18),
            child: Icon(item.icon, color: item.color, size: 38),
            radius: 30,
          ),
          const SizedBox(height: 12),
          Text(
            item.title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: item.progress,
            minHeight: 9,
            backgroundColor: item.color.withOpacity(0.14),
            valueColor: AlwaysStoppedAnimation<Color>(item.color),
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 8),
          Text(
            "${(item.progress * 100).round()}%",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}