import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/bindings.dart';
import 'services/local_storage_service.dart';
import 'app/routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = LocalStorageService();
  await storage.init();
  Get.put(storage);

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialBinding: InitialBinding(),
      initialRoute: '/splash',
      getPages: AppRoutes.routes,
    );
  }
}