import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/UI/styles/colors.dart';
import '../../../authentication/presentation/cubit/auth_cubit.dart';
import '../widgets/pro_tip_card.dart';
import '../widgets/quick_actions_card.dart';
import '../widgets/quick_stats_grid.dart';
import '../widgets/recent_activity_card.dart';
import '../widgets/upcoming_meals_card.dart';
import '../widgets/welcome_header.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yummaly'),
        actions: [
          IconButton(
            onPressed: () {
              context.read<AuthCubit>().logout();
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Header
            const WelcomeHeader(),
            SizedBox(height: 24.h),

            // Quick Stats
            const QuickStatsGrid(),
            SizedBox(height: 24.h),

            // Featured Actions
            const QuickActionsCard(),
            SizedBox(height: 24.h),

            // Recent Activity
            Text(
              'Recent Activity',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 12.h),
            const RecentActivityCard(),
            SizedBox(height: 24.h),

            // Upcoming Meals
            Text(
              'Upcoming Meals',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 12.h),
            const UpcomingMealsCard(),
            SizedBox(height: 24.h),

            // Tips Section
            const ProTipCard(),
          ],
        ),
      ),
    );
  }
}
