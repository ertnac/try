import 'package:flutter/material.dart';
import '../../../widgets/feature_card.dart';

class FeatureSection extends StatelessWidget {
  final bool isLargeScreen;

  const FeatureSection({Key? key, required this.isLargeScreen}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisCount: isLargeScreen ? 3 : 2,
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      childAspectRatio: 1.2,
      children: [
        FeatureCard(
          icon: Icons.camera_alt,
          title: "Scan Pest",
          subtitle: "Use camera to identify pests",
          bgColor: Colors.green[50]!,
          iconColor: Colors.green,
        ),
        FeatureCard(
          icon: Icons.bug_report,
          title: "Pest Library",
          subtitle: "Browse common garden pests",
          bgColor: Color(0xFFFFF8E1),
          iconColor: Colors.orange,
        ),
        FeatureCard(
          icon: Icons.lightbulb_outline,
          title: "Solutions",
          subtitle: "Get treatment recommendations",
          bgColor: Color(0xFFE8F5E9),
          iconColor: Colors.lightGreen,
        ),
      ],
    );
  }
}