import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/profile_controller.dart';
import '../controllers/auth_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final controller = Get.find<ProfileController>();
  final authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Profile"),centerTitle: true),
      body: Obx(
            () => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,spacing: 20,
            children: [
              ListTile(
                leading: CircleAvatar(child: Icon(Icons.person),),
                title:  Text("User: ${controller.userPhone.value}"),
                subtitle:  Text("Total Submissions: ${controller.submissions.length}"),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: controller.submissions.length,
                  itemBuilder: (_, i) => ListTile(
                    title: const Text("Submission"),
                    subtitle: Text(
                      controller.submissions[i].submittedAt.toString(),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Get.toNamed(
                        '/submission-detail',
                        arguments: controller.submissions[i],
                      );
                    },
                  ),
                ),
              ),
              Center(
                child: SizedBox(
                  width: Get.width,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: authController.logout,
                    child: const Text("Logout"),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}