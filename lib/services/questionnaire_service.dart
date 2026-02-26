import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:strelema_task/models/questionnaire_model.dart';
import 'package:strelema_task/models/submission_model.dart';
import 'local_storage_service.dart';

class QuestionnaireService extends GetxService {
  final LocalStorageService storage = Get.find();

  List<QuestionnaireModel> getQuestionnaires() {
    return [
      QuestionnaireModel(
        id: "1",
        title: "Customer Experience Survey",
        description: "Help us improve our overall service quality",
        questions: [
          Question(
            question: "How satisfied are you with our service?",
            options: [
              "Very Satisfied",
              "Satisfied",
              "Neutral",
              "Dissatisfied"
            ],
          ),
          Question(
            question: "How likely are you to recommend us?",
            options: [
              "Very Likely",
              "Likely",
              "Unlikely",
              "Very Unlikely"
            ],
          ),
          Question(
            question: "How would you rate our support team?",
            options: [
              "Excellent",
              "Good",
              "Average",
              "Poor"
            ],
          ),
          Question(
            question: "Was our staff helpful and professional?",
            options: [
              "Yes",
              "Somewhat",
              "No"
            ],
          ),
          Question(
            question: "How can we improve our service?",
            options: [
              "Better Support",
              "Lower Prices",
              "Faster Service",
              "No Suggestions"
            ],
          ),
        ],
      ),

      QuestionnaireModel(
        id: "2",
        title: "Product Feedback Survey",
        description: "Share your experience about our product",
        questions: [
          Question(
            question: "How would you rate the product quality?",
            options: [
              "Excellent",
              "Good",
              "Average",
              "Poor"
            ],
          ),
          Question(
            question: "Is the product easy to use?",
            options: [
              "Very Easy",
              "Easy",
              "Difficult"
            ],
          ),
          Question(
            question: "Does the product meet your expectations?",
            options: [
              "Fully",
              "Partially",
              "Not at all"
            ],
          ),
          Question(
            question: "Would you purchase again?",
            options: [
              "Definitely",
              "Maybe",
              "No"
            ],
          ),
          Question(
            question: "Is the product worth its price?",
            options: [
              "Yes",
              "Not Sure",
              "No"
            ],
          ),
        ],
      ),
    ];
  }

  Future<Position?> getLocation() async {
    bool serviceEnabled =
    await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      Get.snackbar("Location Disabled",
          "Please enable location services");
      return null;
    }

    LocationPermission permission =
    await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar("Permission Denied",
            "Location permission required");
        return null;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar("Permission Permanently Denied",
          "Enable permission from settings");
      return null;
    }

    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }


  Future<bool> submitQuestionnaire({
    required QuestionnaireModel questionnaire,
    required Map<int, String> answers,
  }) async {
    final position = await getLocation();
    if (position == null) return false;

    final submission = SubmissionModel(
      questionnaireId: questionnaire.id,
      submittedAt: DateTime.now(),
      lat: position.latitude,
      lng: position.longitude,
      answers: answers,
    );

    storage.saveSubmission(submission);
    return true;
  }
  QuestionnaireModel? getQuestionnaireById(String id) {
    return getQuestionnaires()
        .firstWhereOrNull((q) => q.id == id);
  }
}