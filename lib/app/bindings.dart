import 'package:get/get.dart';
import 'package:strelema_task/controllers/auth_controller.dart';
import 'package:strelema_task/controllers/home_controller.dart';
import 'package:strelema_task/controllers/profile_controller.dart';
import 'package:strelema_task/controllers/questionnaire_controller.dart';
import 'package:strelema_task/services/auth_service.dart';
import 'package:strelema_task/services/local_storage_service.dart';
import 'package:strelema_task/services/questionnaire_service.dart';
import 'package:strelema_task/services/secure_storage_service.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {

    Get.put(SecureStorageService(), permanent: true);
    Get.put(LocalStorageService(), permanent: true);
    Get.put(AuthService(), permanent: true);
    Get.put(QuestionnaireService(), permanent: true);
    Get.put(AuthController(), permanent: true);
  }
}
class AuthBinding extends Bindings {
  @override
  void dependencies() {
    //Get.lazyPut<AuthController>(() => AuthController());
  }
}
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
class QuestionnaireBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QuestionnaireController>(
            () => QuestionnaireController());
  }
}
class ProfileBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}