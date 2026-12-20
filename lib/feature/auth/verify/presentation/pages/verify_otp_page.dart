import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:authify/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:pinput/pinput.dart';

class VerifyOtpPage extends StatefulWidget {
  const VerifyOtpPage({super.key});

  @override
  State<VerifyOtpPage> createState() => _VerifyOtpPageState();
}

class _VerifyOtpPageState extends State<VerifyOtpPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late final TextEditingController pinController;
  late final FocusNode focusNode;

  @override
  void initState() {
    super.initState();
    pinController = TextEditingController();
    focusNode = FocusNode();
  }

  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  void _goBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.forgetPasswordScreen);
    }
  }

  @override
  Widget build(BuildContext context) {
    final defaultPinTheme = PinTheme(
      width: 48.w,
      height: 54.h,
      textStyle: AppStyles.black18boldStyle.copyWith(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
      ),
      decoration: BoxDecoration(
        color: const Color(0xffF7F8F9),
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: const Color(0xffE8ECF4), width: 1),
      ),
    );

    final focusedPinTheme = defaultPinTheme.copyDecorationWith(
      color: AppColors.whiteColor,
      border: Border.all(color: AppColors.primaryColor, width: 1.5),
    );

    final submittedPinTheme = defaultPinTheme.copyDecorationWith(
      color: AppColors.whiteColor,
      border: Border.all(color: AppColors.primaryColor, width: 1),
    );

    final errorPinTheme = defaultPinTheme.copyDecorationWith(
      border: Border.all(color: Colors.red, width: 1),
    );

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
                    'OTP Verification',
                    style: AppStyles.primaryMeadLineStyle,
                  ),
                  SizedBox(height: 10.h),
                  Text(
                    'Enter the verification code we just sent on your email address.',
                    style: AppStyles.subtitleStyle,
                  ),
                  SizedBox(height: 40.h),
                  Center(
                    child: Pinput(
                      length: 6,
                      controller: pinController,
                      focusNode: focusNode,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                      showCursor: true,
                      defaultPinTheme: defaultPinTheme,
                      focusedPinTheme: focusedPinTheme,
                      submittedPinTheme: submittedPinTheme,
                      errorPinTheme: errorPinTheme,
                      separatorBuilder: (index) => SizedBox(width: 8.w),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the OTP code';
                        }
                        if (value.length < 6) {
                          return 'Please enter all 6 digits';
                        }
                        return null;
                      },
                      onCompleted: (pin) {
                        focusNode.unfocus();
                      },
                    ),
                  ),
                  SizedBox(height: 35.h),
                  PrimayButtonWidget(
                    buttonText: 'Verify',
                    onPress: () {
                      focusNode.unfocus();
                      if (formKey.currentState!.validate()) {
                        GoRouter.of(context).push(AppRoutes.newpassword);
                      }
                    },
                  ),
                  SizedBox(height: 40.h),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "Didn't received code?",
                          style: AppStyles.black15BoldStyle.copyWith(
                            color: AppColors.primaryColor,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            pinController.clear();
                            focusNode.requestFocus();
                          },
                          child: Text(
                            'Resend',
                            style: AppStyles.black15BoldStyle.copyWith(
                              color: AppColors.balckColor,
                            ),
                          ),
                        ),
                      ],
                    ),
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
