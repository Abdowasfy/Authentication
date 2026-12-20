import 'package:authify/core/routing/app_routes.dart';
import 'package:authify/feature/sign%20in/presentation/pages/sign_in_page.dart';
import 'package:go_router/go_router.dart';

class RouterGenerationConfig {
  static GoRouter goRouter = GoRouter(
    initialLocation: AppRoutes.signinpage,
    routes: [
      GoRoute(
        path: AppRoutes.signinpage,
        name: AppRoutes.signinpage,
        builder: (context, state) => const SignInPage(),
      ),
    ],
  );
}
