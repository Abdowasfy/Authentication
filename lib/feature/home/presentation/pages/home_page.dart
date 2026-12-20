import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:authify/core/widgets/primary_outlined_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome Back!',
                          style: AppStyles.primaryMeadLineStyle,
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          'You are signed in to Authify',
                          style: AppStyles.subtitleStyle,
                        ),
                      ],
                    ),
                    CircleAvatar(
                      radius: 24.r,
                      backgroundColor: AppColors.primaryColor.withValues(
                        alpha: 0.12,
                      ),
                      child: Icon(
                        Icons.person_outline,
                        color: AppColors.primaryColor,
                        size: 26.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 28.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(20.w),
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Icon(
                          Icons.verified_user_outlined,
                          color: AppColors.whiteColor,
                          size: 28.sp,
                        ),
                      ),
                      SizedBox(width: 16.w),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Account Verified',
                              style: AppStyles.black18boldStyle.copyWith(
                                color: AppColors.whiteColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'Your session is active and protected.',
                              style: AppStyles.grey12wMediumStyle.copyWith(
                                color: AppColors.whiteColor.withValues(
                                  alpha: 0.85,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 28.h),
                Text('Quick Actions', style: AppStyles.black18boldStyle),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: _QuickActionCard(
                        icon: Icons.security_outlined,
                        title: 'Security',
                        subtitle: 'Manage password',
                        onTap: () {
                          context.push(AppRoutes.forgetPasswordScreen);
                        },
                      ),
                    ),
                    SizedBox(width: 14.w),
                    Expanded(
                      child: _QuickActionCard(
                        icon: Icons.person_outline,
                        title: 'Profile',
                        subtitle: 'Account info',
                        onTap: () {},
                      ),
                    ),
                  ],
                ),
                //const Spacer(),
                const SizedBox(height: 110),
                PrimayOutlinedButtonWidget(
                  buttonText: 'Logout',
                  onPress: () {
                    context.go(AppRoutes.signinpage);
                  },
                ),
                SizedBox(height: 12.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: const Color(0xffF7F8F9),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xffE8ECF4), width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primaryColor, size: 26.sp),
            SizedBox(height: 12.h),
            Text(title, style: AppStyles.black16w500style),
            SizedBox(height: 4.h),
            Text(subtitle, style: AppStyles.grey12wMediumStyle),
          ],
        ),
      ),
    );
  }
}
