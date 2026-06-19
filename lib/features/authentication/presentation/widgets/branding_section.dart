import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animate_do/animate_do.dart';
import '../../../../core/UI/styles/colors.dart';

class BrandingSection extends StatelessWidget {
  const BrandingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return FadeInDown(
      duration: const Duration(milliseconds: 600),
      child: Column(
        children: [
          // Logo with gradient background
          Container(
            width: 100.w,
            height: 100.w,
            decoration: BoxDecoration(
              gradient: AppGradients.primaryGradient,
              borderRadius: BorderRadius.circular(25.r),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Icon(
              Icons.restaurant_menu_rounded,
              size: 50.w,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 24.h),

          // App name
          ShaderMask(
            shaderCallback: (bounds) => AppGradients.primaryGradient.createShader(bounds),
            child: Text(
              'Yummaly',
              style: GoogleFonts.inter(
                fontSize: 36.sp,
                fontWeight: FontWeight.w800,
                color: Colors.white,
                letterSpacing: -1,
              ),
            ),
          ),
          SizedBox(height: 8.h),

          Text(
            'Delicious meals, delivered fresh',
            style: GoogleFonts.inter(
              fontSize: 14.sp,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
