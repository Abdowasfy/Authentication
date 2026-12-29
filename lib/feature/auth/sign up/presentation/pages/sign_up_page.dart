import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:authify/core/utils/app_validators.dart';
import 'package:authify/core/widgets/custom_text_field.dart';
import 'package:authify/core/widgets/primary_button_widget.dart';
import 'package:authify/feature/auth/sign%20in/presentation/widgets/google_sign_in.dart';
import 'package:authify/feature/auth/sign%20up/presentation/cubit/sign_up_cubit.dart';
import 'package:authify/feature/auth/sign%20up/presentation/cubit/sign_up_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late TextEditingController usernameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmPasswordController;
  bool isPasswordHidden = true;
  bool isConfirmPasswordHidden = true;

  @override
  void initState() {
    super.initState();
    usernameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 50.h),
                Text(
                  'Hello! Register to get\nstarted',
                  style: AppStyles.primaryMeadLineStyle,
                ),
                SizedBox(height: 40.h),
                CustomTextField(
                  hintText: "Username",
                  controller: usernameController,
                  validator: AppValidators.username,
                ),
                SizedBox(height: 18.h),
                CustomTextField(
                  hintText: "Enter Your Email",
                  controller: emailController,
                  validator: AppValidators.email,
                ),
                SizedBox(height: 18.h),
                CustomTextField(
                  hintText: "Enter Your Password",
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
                  hintText: "Confirm password",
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
                SizedBox(height: 25.h),
                BlocConsumer<SignUpCubit, SignUpState>(
                  listener: (context, state) {
                    if (state is SignUpSuccess) {
                      context.go(AppRoutes.signinpage);
                    }

                    if (state is SignUpFailure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return PrimayButtonWidget(
                      buttonText: state is SignUpLoading
                          ? "Loading..."
                          : "Register",
                      onPress: state is SignUpLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                context.read<SignUpCubit>().signUp(
                                      username: usernameController.text.trim(),
                                      email: emailController.text.trim(),
                                      password: passwordController.text,
                                    );
                              }
                            },
                    );
                  },
                ),
                SizedBox(height: 20.h),
                Divider(radius: BorderRadius.circular(100)),
                SizedBox(height: 24.h),
                const GoogleSignIn(),
                SizedBox(height: 30.h),
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account?",
                        style: AppStyles.black15BoldStyle.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          if (context.canPop()) {
                            context.pop();
                          } else {
                            context.go(AppRoutes.signinpage);
                          }
                        },
                        child: Text(
                          "Login Now",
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
    );
  }
}
