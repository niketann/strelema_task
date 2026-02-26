import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:strelema_task/controllers/questionnaire_controller.dart';

class QuestionnaireScreen extends StatelessWidget {
  QuestionnaireScreen({super.key});

  final controller = Get.find<QuestionnaireController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Questionnaire")),
      body: Obx(() {
        if (controller.questionnaire == null) {
          return const Center(child: CircularProgressIndicator());
        }

        final questionnaire = controller.questionnaire!;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (int i = 0; i < questionnaire.questions.length; i++)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    questionnaire.questions[i].question,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  ...questionnaire.questions[i].options.map(
                        (opt) => RadioListTile(
                      value: opt,
                      groupValue: controller.answers[i],
                      onChanged: (val) =>
                          controller.selectAnswer(i, val.toString()),
                      title: Text(opt),
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            const SizedBox(height: 20),
            Obx(
                  () => ElevatedButton(
                onPressed:
                controller.isSubmitting.value ? null : controller.submit,
                child: controller.isSubmitting.value
                    ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : const Text("Submit"),
              ),
            ),
          ],
        );
      }),
    );
  }
}