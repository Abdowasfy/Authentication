import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/core/styling/app_colors.dart';
import 'package:authify/core/styling/app_styles.dart';
import 'package:authify/core/utils/app_validators.dart';
import 'package:authify/core/widgets/custom_text_field.dart';
import 'package:authify/core/widgets/primary_button_widget.dart';
import 'package:authify/feature/auth/sign%20in/presentation/cubit/sign_in_cubit.dart';
import 'package:authify/feature/auth/sign%20in/presentation/cubit/sign_in_state.dart';
import 'package:authify/feature/auth/sign%20in/presentation/widgets/google_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  bool isPasswordHidden = true;

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 16.h,
        ),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 70),

                Text(
                  'Welcome back! \nAgain!',
                  style: AppStyles.primaryMeadLineStyle,
                ),

                const SizedBox(height: 130),

                CustomTextField(
                  hintText: "Enter Your Email",
                  controller: emailController,
                  validator: AppValidators.email,
                ),

                const SizedBox(height: 25),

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

                const SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      context.push(AppRoutes.forgetPasswordScreen);
                    },
                    child: Text(
                      "Forgot password?",
                      style: AppStyles.black15BoldStyle.copyWith(
                        color: AppColors.greyColor,
                      ),
                    ),
                  ),
                ),

                BlocConsumer<SignInCubit, SignInState>(
                  listener: (context, state) {
                    if (state is SignInSuccess) {
                      context.go(AppRoutes.homePage);
                    }

                    if (state is SignInFailure) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(state.errorMessage),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    return PrimayButtonWidget(
                      buttonText: state is SignInLoading
                          ? "Loading..."
                          : "Login",
                      onPress: state is SignInLoading
                          ? null
                          : () {
                              if (formKey.currentState!.validate()) {
                                context.read<SignInCubit>().signIn(
                                      email: emailController.text.trim(),
                                      password: passwordController.text,
                                    );
                              }
                            },
                    );
                  },
                ),

                const SizedBox(height: 20),

                Divider(
                  radius: BorderRadius.circular(100),
                ),

                const SizedBox(height: 40),

                GoogleSignIn(),

                const SizedBox(height: 100),

                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don’t have an account?",
                        style: AppStyles.black15BoldStyle.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          context.push(AppRoutes.signuppage);
                        },
                        child: Text(
                          "Register Now",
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