import 'package:get/get.dart';
import 'package:strelema_task/models/questionnaire_model.dart';
import 'package:strelema_task/services/questionnaire_service.dart';

class QuestionnaireController extends GetxController {
  final QuestionnaireService service =
  Get.find<QuestionnaireService>();

  QuestionnaireModel? questionnaire;

  var answers = <int, String>{}.obs;
  var isSubmitting = false.obs;

  @override
  void onInit() {
    questionnaire = Get.arguments as QuestionnaireModel;
    super.onInit();
  }

  void selectAnswer(int index, String value) {
    answers[index] = value;
  }

  Future<void> submit() async {
    if (questionnaire == null) return;

    if (answers.length != questionnaire!.questions.length) {
      Get.snackbar("Error", "Please answer all questions");
      return;
    }

    isSubmitting.value = true;

    final success = await service.submitQuestionnaire(
      questionnaire: questionnaire!,
      answers: Map.from(answers),
    );

    isSubmitting.value = false;

    if (success) {
      Get.snackbar("Success", "Submitted Successfully");
      Get.offAllNamed('/home');
    } else {
      Get.snackbar("Error", "Submission Failed");
    }
  }
}