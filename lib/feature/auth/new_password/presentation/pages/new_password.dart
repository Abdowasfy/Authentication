import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:authify/core/utils/app_validators.dart';
import 'package:authify/core/widgets/custom_text_field.dart';
import 'package:authify/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class NewPassword extends StatefulWidget {
  const NewPassword({super.key});

  @override
  State<NewPassword> createState() => _NewPasswordState();
}

class _NewPasswordState extends State<NewPassword> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  @override
  void initState() {
    super.initState();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.verifyOtpScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 12.h),
                  GestureDetector(
                    onTap: _goBack,
                    child: Container(
                      width: 41.w,
                      height: 41.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: AppColors.whiteColor,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(
                          color: const Color(0xffE8ECF4),
                          width: 1,
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 18.sp,
                        color: AppColors.balckColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text(
                    'Create new password',
                    style: AppStyles.primaryMeadLineStyle,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Your new password must be unique from those previously used.',
                    style: AppStyles.subtitleStyle,
                  ),
                  SizedBox(height: 40.h),
                  CustomTextField(
                    hintText: 'New Password',
                    controller: passwordController,
                    validator: AppValidators.password,
                    isPassword: isPasswordHidden,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isPasswordHidden = !isPasswordHidden;
                        });
                      },
                      icon: Icon(
                        isPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: AppColors.greyColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 18.h),
                  CustomTextField(
                    hintText: 'Confirm Password',
                    controller: confirmPasswordController,
                    validator: (value) => AppValidators.confirmPassword(
                      value,
                      passwordController.text,
                    ),
                    isPassword: isConfirmPasswordHidden,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          isConfirmPasswordHidden = !isConfirmPasswordHidden;
                        });
                      },
                      icon: Icon(
                        isConfirmPasswordHidden
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: AppColors.greyColor,
                      ),
                    ),
                  ),
                  SizedBox(height: 35.h),
                  PrimayButtonWidget(
                    buttonText: 'Reset Password',
                    onPress: () {
                      if (formKey.currentState!.validate()) {
                        context.go(AppRoutes.signinpage);
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}