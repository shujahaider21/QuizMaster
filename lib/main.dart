import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes.dart';
import 'controllers/auth_controller.dart';
import 'services/firebase_service.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.init(); // initializes Firebase
  // Initialize controllers
  Get.put(AuthController());
  runApp(const QuizMasterApp());
}

class QuizMasterApp extends StatelessWidget {
  const QuizMasterApp({super.key});

  // Palette colors (as required)
  static const Color cText1 = Color(0xFFab3cfc);
  static const Color cBg1 = Color(0xFF7e6df3);
  static const Color cBg2 = Color(0xFF7c589a);
  static const Color cBg3 = Color(0xFF9f8cca);
  static const Color cText2 = Color(0xFF7e6df3);
  static const Color cText3 = Color(0xFF533b7c);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'QuizMaster',
      theme: ThemeData(
        primaryColor: cBg1,
        scaffoldBackgroundColor: Colors.white,
        textTheme: GoogleFonts.poppinsTextTheme(textTheme),
        appBarTheme: AppBarTheme(
          elevation: 0,
          backgroundColor: Colors.white,
          iconTheme: const IconThemeData(color: cText1),
          titleTextStyle: GoogleFonts.poppins(
            color: cText1,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: cBg2),
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),

      initialRoute: Routes.splash,
      getPages: AppRoutes.routes,
    );
  }
}
