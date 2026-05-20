import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:latres/service/storage_service.dart';
import 'package:latres/routes/app_pages.dart';
import 'package:latres/routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final storage = await StorageService().init();
  Get.put(storage);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = Get.find<StorageService>();

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'NontonYuk',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          secondary: Colors.white,
          brightness: Brightness.dark,
          surface: Colors.black,
          onSurface: Colors.white,
        ),
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          surfaceTintColor: Colors.transparent,
        ),
        useMaterial3: true,
      ),
      initialRoute: storage.isLoggedIn ? Routes.MAIN : Routes.LOGIN,
      getPages: AppPages.pages,
    );
  }
}
