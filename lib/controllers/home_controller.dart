import 'package:get/get.dart';
import 'package:strelema_task/models/questionnaire_model.dart';
import 'package:strelema_task/services/questionnaire_service.dart';

class HomeController extends GetxController {
  final QuestionnaireService _service =
  Get.find<QuestionnaireService>();

  var questionnaires = <QuestionnaireModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadQuestionnaires();
  }

  void loadQuestionnaires() {
    questionnaires.value = _service.getQuestionnaires();
  }
}