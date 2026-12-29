import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/feature/auth/forget_password/presentation/pages/forget_password.dart';
import 'package:authify/feature/auth/new_password/presentation/pages/new_password.dart';
import 'package:authify/feature/auth/sign%20in/presentation/cubit/sign_in_cubit.dart';
import 'package:authify/feature/auth/sign%20in/presentation/pages/sign_in_page.dart';
import 'package:authify/feature/auth/sign%20up/presentation/cubit/sign_up_cubit.dart';
import 'package:authify/feature/auth/sign%20up/presentation/pages/sign_up_page.dart';
import 'package:authify/feature/auth/splash/presentation/pages/splash_page.dart';
import 'package:authify/feature/auth/verify/presentation/pages/verify_otp_page.dart';
import 'package:authify/feature/home/presentation/pages/home_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.splashscreen,
    routes: [
      GoRoute(
        path: AppRoutes.splashscreen,
        name: AppRoutes.splashscreen,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.signinpage,
        name: AppRoutes.signinpage,
        builder: (context, state) => BlocProvider(
          create: (context) => SignInCubit(),
          child: const SignInPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.signuppage,
        name: AppRoutes.signuppage,
        builder: (context, state) => BlocProvider(
          create: (context) => SignUpCubit(),
          child: const SignUpPage(),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgetPasswordScreen,
        name: AppRoutes.forgetPasswordScreen,
        builder: (context, state) => const ForgetPassword(),
      ),
      GoRoute(
        path: AppRoutes.verifyOtpScreen,
        name: AppRoutes.verifyOtpScreen,
        builder: (context, state) => const VerifyOtpPage(),
      ),
      GoRoute(
        path: AppRoutes.newpassword,
        name: AppRoutes.newpassword,
        builder: (context, state) => const NewPassword(),
      ),
      GoRoute(
        path: AppRoutes.homePage,
        name: AppRoutes.homePage,
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
