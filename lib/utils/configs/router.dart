import 'package:dwaya/models/user/user_model.dart';
import 'package:dwaya/providers/auth_provider.dart';
import 'package:dwaya/ui/screens/appointment/doctors_screen.dart';
import 'package:dwaya/ui/screens/auth/login_screen.dart';
import 'package:dwaya/ui/screens/pharmacy/pharmacies_screen.dart';
import 'package:dwaya/ui/screens/auth/register/doctor_screen.dart';
import 'package:dwaya/ui/screens/auth/register/pharmacist_screen.dart';
import 'package:dwaya/ui/screens/auth/register/register_screen.dart';
import 'package:dwaya/ui/screens/auth/register/role_screen.dart';
import 'package:dwaya/ui/screens/ecom/product_screen.dart';
import 'package:dwaya/ui/screens/home_screen.dart';
import 'package:dwaya/ui/screens/profile_screen.dart';
import 'package:dwaya/utils/snackbar_utils.dart';
import 'package:dwaya/ui/screens/presentation/onboading_screen.dart';
import 'package:dwaya/ui/screens/presentation/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';


class _AuthListenable extends ChangeNotifier {
  _AuthListenable(Ref ref) {
    ref.listen<UserModel?>(authProvider, (_, __) => notifyListeners());
  }
}

final _authListenableProvider = Provider((ref) => _AuthListenable(ref));

final routerProvider = Provider<GoRouter>((ref) {
  final listenable = ref.watch(_authListenableProvider);

  return GoRouter(
    navigatorKey: navigatorKey,
    initialLocation: '/splash',
    refreshListenable: listenable,
    redirect: (context, state) {
      final path = state.uri.toString();

      // Never redirect away from splash or onboarding — they handle their own navigation
      if (path == '/splash' || path == '/onboarding') return null;

      final user = ref.read(authProvider);
      final isAuthenticated = user != null;

      // Pure auth routes — redirect authenticated users away
      final isOnAuthRoute =
          path == '/login' ||
          path == '/register' ||
          path == '/role';

      if (!isAuthenticated && !isOnAuthRoute) {
        return '/login';
      }

      if (isAuthenticated && isOnAuthRoute) {
        // Post-login: redirect based on role and profile completion
        if (user.role == 'DOCTOR' && !user.isProfileCompleted) {
          return '/doctor';
        }
        if (user.role == 'PHARMACIST' && !user.isProfileCompleted) {
          return '/pharmacist';
        }
        return '/home';
      }

      return null;
    },

    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const Splash(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/role',
        builder: (context, state) => RoleScreen(
          basicInfo: Map<String, String>.from(state.extra as Map),
        ),
      ),
      GoRoute(
        path: '/pharmacist',
        builder: (context, state) => const PharmacistScreen(),
      ),
      GoRoute(
        path: '/doctor',
        builder: (context, state) => const DoctorScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/shop',
        builder: (context, state) => const ShopScreen(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfileScreen(),
      ),
      GoRoute(
        path: '/doctors',
        builder: (context, state) => const DoctorsScreen(),
      ),
      GoRoute(
        path: '/pharmacies',
        builder: (context, state) => const PharmaciesScreen(),
      ),
    ],
  );
});
