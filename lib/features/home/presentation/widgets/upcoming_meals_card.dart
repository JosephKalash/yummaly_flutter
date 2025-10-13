import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/UI/styles/colors.dart';

class UpcomingMealsCard extends StatelessWidget {
  const UpcomingMealsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12.r),
        boxShadow: [
          BoxShadow(
            color: AppColors.neutral300.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          _MealItem(
            name: 'Truffle Pasta Carbonara',
            restaurant: 'Giuseppe\'s Italian',
            delivery: 'Tomorrow, 7:00 PM',
          ),
          Divider(height: 20.h, color: AppColors.neutral300),
          _MealItem(
            name: 'Teriyaki Salmon Bowl',
            restaurant: 'Dragon Garden',
            delivery: 'Jan 17, 6:30 PM',
          ),
          Divider(height: 20.h, color: AppColors.neutral300),
          _MealItem(
            name: 'Chicken Burrito Bowl',
            restaurant: 'Taco Libre',
            delivery: 'Jan 19, 7:15 PM',
          ),
          SizedBox(height: 12.h),
          TextButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Navigate to Meals tab'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            child: Text(
              'View All Meals',
              style: TextStyle(
                fontSize: 14.sp,
                color: AppColors.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MealItem extends StatelessWidget {
  final String name;
  final String restaurant;
  final String delivery;

  const _MealItem({
    required this.name,
    required this.restaurant,
    required this.delivery,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(
            Icons.restaurant,
            size: 20.w,
            color: AppColors.primary,
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                restaurant,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                delivery,
                style: TextStyle(
                  fontSize: 12.sp,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
