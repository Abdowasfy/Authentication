import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:authify/core/widgets/custom_text_field.dart';
import 'package:authify/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController emailController;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  void _goBackToSignIn() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.signinpage);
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
                    onTap: _goBackToSignIn,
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
                    'Forgot Password?',
                    style: AppStyles.primaryMeadLineStyle,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    "Don't worry! It occurs. Please enter the email address linked with your account.",
                    style: AppStyles.subtitleStyle,
                  ),
                  SizedBox(height: 40.h),
                  CustomTextField(
                    hintText: "Enter Your Email",
                    controller: emailController,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please Enter Your Email";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 30.h),
                  PrimayButtonWidget(
                    buttonText: "Send Code",
                    onPress: () {
                      if (formKey.currentState!.validate()) {
                        GoRouter.of(context).push(AppRoutes.verifyOtpScreen);
                      }
                    },
                  ),
                  SizedBox(height: 40.h),
                 
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}