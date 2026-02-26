import 'package:get/get.dart';
import 'package:strelema_task/models/submission_model.dart';
import 'package:strelema_task/services/local_storage_service.dart';

class ProfileController extends GetxController {
  final storage = Get.find<LocalStorageService>();

  var submissions = <SubmissionModel>[].obs;
  var userPhone = ''.obs;

  @override
  void onInit() {
    userPhone.value = storage.getUser() ?? '';
    submissions.value = storage.getSubmissions();
    super.onInit();
  }
}