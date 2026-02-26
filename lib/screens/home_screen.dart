import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/home_controller.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Questionnaires"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Get.toNamed('/profile'),
          )
        ],
      ),
      body: Obx(
            () => ListView.builder(
          itemCount: controller.questionnaires.length,
          itemBuilder: (_, index) {
            final item = controller.questionnaires[index];
            return ListTile(
              title: Text(item.title),
              subtitle: Text(item.description),
              onTap: () => Get.toNamed(
                '/questionnaire',
                arguments: item,
              ),
            );
          },
        ),
      ),
    );
  }
}