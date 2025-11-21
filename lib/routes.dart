import 'package:get/get.dart';
import 'screens/splash_screen.dart';
import 'screens/choose_auth_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/quizzes_screen.dart';
import 'screens/quiz_play_screen.dart';
import 'screens/result_screen.dart';
import 'screens/profile_screen.dart';

class Routes {
  static const splash = '/';
  static const choose = '/choose';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const quizzes = '/quizzes';
  static const play = '/play';
  static const result = '/result';
  static const profile = '/profile';
}

class AppRoutes {
  static final routes = [
    GetPage(name: Routes.splash, page: () => const SplashScreen()),
    GetPage(name: Routes.choose, page: () => const ChooseAuthScreen()),
    GetPage(name: Routes.login, page: () => const LoginScreen()),
    GetPage(name: Routes.signup, page: () => const SignupScreen()),
    GetPage(name: Routes.home, page: () => const HomeScreen()),
    GetPage(name: Routes.quizzes, page: () => const QuizzesScreen()),
    GetPage(name: Routes.play, page: () => const QuizPlayScreen()),
    GetPage(name: Routes.result, page: () => const ResultScreen()),
    GetPage(name: Routes.profile, page: () => const ProfileScreen()),
  ];
}
