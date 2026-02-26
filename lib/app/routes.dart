
import 'package:get/get.dart';
import 'package:strelema_task/app/bindings.dart';
import 'package:strelema_task/screens/home_screen.dart';
import 'package:strelema_task/screens/login_screen.dart';
import 'package:strelema_task/screens/profile_screen.dart';
import 'package:strelema_task/screens/questionnaire_screen.dart';
import 'package:strelema_task/screens/register_screen.dart';
import 'package:strelema_task/screens/splash_screen.dart';
import 'package:strelema_task/screens/submission_detail_screen.dart';


class AppRoutes {
  static final routes = [
    GetPage(
      name: '/login',
      page: () => LoginScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/register',
      page: () => RegisterScreen(),
      binding: AuthBinding(),
    ),
    GetPage(
      name: '/home',
      page: () => HomeScreen(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: '/questionnaire',
      page: () => QuestionnaireScreen(),
      binding: QuestionnaireBinding(),
    ),
    GetPage(
      name: '/profile',
      page: () => ProfileScreen(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: '/splash',
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: '/submission-detail',
      page: () => SubmissionDetailScreen(),
    ),
  ];
}
