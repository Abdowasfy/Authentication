import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/feature/forget_password/presentation/pages/forget_password.dart';
import 'package:authify/feature/new_password/presentation/pages/new_password.dart';
import 'package:authify/feature/sign%20in/presentation/pages/sign_in_page.dart';
import 'package:authify/feature/sign%20up/presentation/pages/sign_up_page.dart';
import 'package:authify/feature/splash/presentation/pages/splash_page.dart';
import 'package:authify/feature/verify/presentation/pages/verify_otp_page.dart';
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
        builder: (context, state) => const SignInPage(),
      ),
      GoRoute(
        path: AppRoutes.signuppage,
        name: AppRoutes.signuppage,
        builder: (context, state) => const SignUpPage(),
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
    ],
  );
}
