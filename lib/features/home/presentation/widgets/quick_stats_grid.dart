import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'stat_card.dart';

class QuickStatsGrid extends StatelessWidget {
  const QuickStatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12.w,
      mainAxisSpacing: 12.h,
      childAspectRatio: 1.4,
      children: const [
        StatCard(emoji: '🎯', value: '\$120', label: 'Total Savings'),
        StatCard(emoji: '🍽️', value: '8', label: 'Upcoming Meals'),
        StatCard(emoji: '📦', value: '12', label: 'Orders This Month'),
        StatCard(emoji: '⭐', value: '4.8', label: 'Avg. Rating'),
      ],
    );
  }
}
