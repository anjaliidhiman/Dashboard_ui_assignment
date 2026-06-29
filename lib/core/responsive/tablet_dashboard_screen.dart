import 'package:dashboard_assignment/widgets/main_content.dart';
import 'package:dashboard_assignment/widgets/right_panel.dart';
import 'package:dashboard_assignment/widgets/sidebar.dart';
import 'package:dashboard_assignment/widgets/tablet_main_content.dart';
import 'package:flutter/material.dart';

class TabletDashboardScreen extends StatelessWidget {
  const TabletDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            const SizedBox(width: 260, child: Sidebar()),

            Expanded(
              child: Column(
                children: [
                  // ✅ APP BAR ONLY FOR MAIN + RIGHT
                  Container(
                    height: 60,
                    decoration: BoxDecoration(color: Colors.grey.shade200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        const Text(
                          "Home",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.black45,
                          ),
                        ),

                        const Spacer(),

                        SizedBox(
                          width: size.width * 0.3,
                          child: TextField(
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 10,
                              ),
                              hintText: "Search",
                              hintStyle: TextStyle(color: Colors.grey),
                              suffixIcon: const Icon(
                                Icons.search,
                                color: Colors.grey,
                                size: 20,
                              ),

                              filled: true,
                              fillColor: Colors.black,

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                                borderSide: BorderSide.none,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 10),

                        SizedBox(
                          width: 290,

                          height: double.infinity,
                          child: Row(
                            children: [
                              SizedBox(width: 8),
                              Icon(Icons.calendar_month),
                              SizedBox(width: 12),
                              Icon(Icons.notifications_none_outlined),
                              SizedBox(width: 12),
                              Icon(Icons.power_settings_new),
                              Spacer(),
                              Icon(Icons.circle),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // CONTENT AREA
                  Expanded(
                    child: Row(
                      children: const [
                        Expanded(child: TabletMainContent()),

                        SizedBox(width: 300, child: RightPanel()),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
