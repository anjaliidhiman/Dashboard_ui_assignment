import 'package:dashboard_assignment/controller/dashboard_controller.dart';
import 'package:dashboard_assignment/core/responsive/mobile_dashboard_responsive.dart';
import 'package:dashboard_assignment/core/responsive/responsive.dart';
import 'package:dashboard_assignment/core/responsive/tablet_dashboard_screen.dart';
import 'package:dashboard_assignment/view/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

void main() {
  Get.put(DashboardController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'DashBoard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xffF5F6FA),
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: true,
      ),

      home: ResponsiveLayout(
        desktop: DashboardScreen(),
        tablet: TabletDashboardScreen(),
        mobile: MobileDashboardResponsive(),
      ),
    );
  }
}
