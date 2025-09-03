import 'package:flutter/material.dart';
import 'detection_card.dart';

class RecentDetections extends StatelessWidget {
  final bool isLargeScreen;

  const RecentDetections({Key? key, required this.isLargeScreen}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Recent Detections",
          style: TextStyle(
            fontSize: isLargeScreen ? 22 : 20,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
        SizedBox(height: 16),
        SizedBox(
          height: isLargeScreen ? 180 : 150,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              DetectionCard(
                pest: "Aphids",
                accuracy: "85%",
                date: "Today",
                color: Colors.green,
              ),
              DetectionCard(
                pest: "Spider Mites",
                accuracy: "92%",
                date: "Yesterday",
                color: Colors.orange,
              ),
              DetectionCard(
                pest: "Caterpillars",
                accuracy: "78%",
                date: "2 days ago",
                color: Colors.brown,
              ),
            ],
          ),
        ),
      ],
    );
  }
}