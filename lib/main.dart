import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_localization/easy_localization.dart';

import 'core/UI/styles/colors.dart';
import 'features/authentication/presentation/cubit/auth_cubit.dart';
import 'features/authentication/presentation/widgets/auth_wrapper.dart';
import 'injectable/injectable.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // Initialize dependency injection
  await configureDependencies();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: const YummalyApp(),
    ),
  );
}

/// Main application widget
/// Follows Single Responsibility Principle - only handles app-level configuration
class YummalyApp extends StatelessWidget {
  const YummalyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider<AuthCubit>(
              create: (context) => get<AuthCubit>()..checkAuthStatus(),
            ),
          ],
          child: MaterialApp(
            title: 'Yummaly',
            debugShowCheckedModeBanner: false,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            theme: ThemeData(
              primarySwatch: MaterialColor(
                AppColors.primary.toARGB32(),
                <int, Color>{
                  50: AppColors.primary.withValues(alpha: 0.1),
                  100: AppColors.primary.withValues(alpha: 0.2),
                  200: AppColors.primary.withValues(alpha: 0.3),
                  300: AppColors.primary.withValues(alpha: 0.4),
                  400: AppColors.primary.withValues(alpha: 0.5),
                  500: AppColors.primary,
                  600: AppColors.primary.withValues(alpha: 0.7),
                  700: AppColors.primary.withValues(alpha: 0.8),
                  800: AppColors.primary.withValues(alpha: 0.9),
                  900: AppColors.primary,
                },
              ),
              fontFamily: 'Poppins',
              scaffoldBackgroundColor: AppColors.background,
              appBarTheme: AppBarTheme(
                backgroundColor: AppColors.background,
                elevation: 0,
                iconTheme: const IconThemeData(color: AppColors.textPrimary),
                titleTextStyle: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ),
            home: const AuthWrapper(),
          ),
        );
      },
    );
  }
}
