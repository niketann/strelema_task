import 'package:hive_flutter/hive_flutter.dart';
import 'package:strelema_task/models/submission_model.dart';


class LocalStorageService {
  static const String submissionBox = "submissions";
  static const String userBox = "user";

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox(submissionBox);
    await Hive.openBox(userBox);
  }

  Box get submission => Hive.box(submissionBox);
  Box get user => Hive.box(userBox);

  void saveUser(String phone) {
    user.put("currentUser", phone);
  }

  String? getUser() {
    return user.get("currentUser");
  }

  void logout() {
    user.clear();
  }

  void saveSubmission(SubmissionModel model) {
    submission.add(model.toMap());
  }

  List<SubmissionModel> getSubmissions() {
    return submission.values
        .map((e) => SubmissionModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }
}