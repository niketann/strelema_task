import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:strelema_task/models/submission_model.dart';
import 'package:strelema_task/services/questionnaire_service.dart';

class SubmissionDetailScreen extends StatelessWidget {
  SubmissionDetailScreen({super.key});

  final SubmissionModel submission =
  Get.arguments as SubmissionModel;

  final QuestionnaireService service =
  Get.find<QuestionnaireService>();

  @override
  Widget build(BuildContext context) {
    final questionnaire =
    service.getQuestionnaireById(submission.questionnaireId);

    return Scaffold(
      appBar: AppBar(title: const Text("Submission Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              questionnaire?.title ?? "Questionnaire",
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),

            const SizedBox(height: 10),

            Text("Submitted At:",
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(submission.submittedAt.toString()),

            const SizedBox(height: 10),

            Text("Location:",
                style: const TextStyle(fontWeight: FontWeight.bold)),
            Text(
                "Lat: ${submission.lat}, Lng: ${submission.lng}"),

            const SizedBox(height: 20),

            const Text("Answers:",
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 16)),

            const SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: submission.answers.entries.map((entry) {
                  final questionText =
                      questionnaire?.questions[entry.key].question ??
                          "Question ${entry.key + 1}";

                  return Card(
                    child: ListTile(
                      title: Text(questionText),
                      subtitle:
                      Text("Selected: ${entry.value}"),
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}