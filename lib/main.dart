import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'app/bindings/initial_binding.dart';
import 'app/routes/app_pages.dart';
import 'app/routes/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    const NakshatrApp(),
  );
}

class NakshatrApp extends StatelessWidget {
  const NakshatrApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Nakshatr',

      initialRoute: AppRoutes.personaSelector,

      initialBinding: InitialBinding(),

      getPages: AppPages.pages,

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E93FB),
        ),
      ),
    );
  }
}