import 'package:authify/core/styling/app_assets.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class GoogleSignIn extends StatelessWidget {
  const GoogleSignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 55.h,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: const Color(0xffE8ECF4), width: 1),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text("Sign In With Google", style: AppStyles.subtitleStyle),
            SvgPicture.asset(
              AppAssets.googlesvgIcon,
              width: 26.w,
              height: 26.w,
            ),
          ],
        ),
      ),
    );
  }
}
