import 'package:fawn_dairy_app/features/screens/ai/ai_screen.dart';
import 'package:fawn_dairy_app/features/screens/leads/lead_screen.dart';
import 'package:fawn_dairy_app/features/screens/task/task_screen.dart';

import '../features/auth/forgot_password/forgot_password_screen.dart';
import '../features/auth/onboarding/onboarding_screen.dart';
import '../features/auth/sign_in/sign_in_screen.dart';
import '../features/auth/sign_up/sign_up_screen.dart';
import '../features/auth/splash/splash_screen.dart';
import '../features/screens/bottom_nav_bar/bottom_nav_bar_screen.dart';
import '../features/screens/home/home_screen.dart';
import '../features/screens/notification/notification_screen.dart';
import '../features/screens/profile/profile_screen.dart';
import 'route_names.dart';

import 'package:go_router/go_router.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splashScreen,
    routes: [
      //auth screens
      GoRoute(
        path: RouteNames.splashScreen,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.onBoardingScreen,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RouteNames.signInScreen,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: RouteNames.signUpScreen,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: RouteNames.forgotPasswordScreen,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),

      //screens
      GoRoute(
        path: RouteNames.bottomNavigationScreen,
        builder: (context, state) => const BottomNavBarScreen(),
      ),
      GoRoute(
        path: RouteNames.bottomNavigationScreen,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: RouteNames.profileScreen,
        builder: (context, state) => const ProfileScreen(),
      ),
       GoRoute(
        path: RouteNames.aiScreen,
        builder: (context, state) => const AiScreen(),
      ),
       GoRoute(
        path: RouteNames.leadScreen,
        builder: (context, state) => const LeadScreen(),
      ),
       GoRoute(
        path: RouteNames.taskScreen,
        builder: (context, state) => const TaskScreen(),
      ),
  GoRoute(
        path: RouteNames.notificationScreen,
        builder: (context, state) => const NotificationScreen(),
      ),


    ],
  );
}
