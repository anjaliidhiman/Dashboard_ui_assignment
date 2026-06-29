// import 'package:dashboard_assignment/widgets/drawer.dart';
// import 'package:dashboard_assignment/widgets/right_panel.dart';

// import 'package:dashboard_assignment/widgets/tablet_main_content.dart';
// import 'package:flutter/material.dart';

// class MobileDashboardResponsive extends StatelessWidget {
//   const MobileDashboardResponsive({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
//     return Scaffold(
//       key: scaffoldKey,
//       drawer: MyDrawer(),
//       body: SafeArea(
//         child: Row(
//           children: [
//             // const SizedBox(width: 260, child: Sidebar()),
//             Expanded(
//               child: Column(
//                 children: [
//                   // ✅ APP BAR ONLY FOR MAIN + RIGHT
//                   Container(
//                     height: 60,
//                     decoration: BoxDecoration(color: Colors.grey.shade200),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 10,
//                     ),
//                     child: Row(
//                       children: [
//                         IconButton(
//                           onPressed: () {
//                             scaffoldKey.currentState?.openDrawer();
//                           },
//                           icon: Icon(Icons.menu),
//                         ),
//                         SizedBox(width: 20),
//                         const Text(
//                           "Home",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.black45,
//                           ),
//                         ),

//                         const Spacer(),

//                         SizedBox(
//                           width: size.width * 0.3,
//                           child: TextField(
//                             decoration: InputDecoration(
//                               contentPadding: EdgeInsets.symmetric(
//                                 horizontal: 15,
//                                 vertical: 10,
//                               ),
//                               hintText: "Search",
//                               hintStyle: TextStyle(color: Colors.grey),
//                               suffixIcon: const Icon(
//                                 Icons.search,
//                                 color: Colors.grey,
//                                 size: 20,
//                               ),

//                               filled: true,
//                               fillColor: Colors.black,

//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(15),
//                                 borderSide: BorderSide.none,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 10),

//                         SizedBox(
//                           width: 290,

//                           height: double.infinity,
//                           child: Row(
//                             children: [
//                               SizedBox(width: 8),
//                               Icon(Icons.calendar_month),
//                               SizedBox(width: 12),
//                               Icon(Icons.notifications_none_outlined),
//                               SizedBox(width: 12),
//                               Icon(Icons.power_settings_new),
//                               Spacer(),
//                               Icon(Icons.circle),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   // CONTENT AREA
//                   Expanded(
//                     child: Row(
//                       children: const [
//                         Expanded(child: TabletMainContent()),

//                         SizedBox(width: 300, child: RightPanel()),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:dashboard_assignment/widgets/drawer.dart';
import 'package:dashboard_assignment/widgets/mobile_main_content.dart';
import 'package:dashboard_assignment/widgets/right_panel.dart';
import 'package:flutter/material.dart';

class MobileDashboardResponsive extends StatelessWidget {
  const MobileDashboardResponsive({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

    return Scaffold(
      key: scaffoldKey,
      drawer: const MyDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _AppBar(scaffoldKey: scaffoldKey),
            Expanded(
              child: Row(
                children: [
                  Expanded(child: MobileMainContent()),

                  size.width < 915 && size.width > 600
                      ? Expanded(
                          child: SizedBox(width: 110, child: RightPanel()),
                        )
                      : SizedBox(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppBar extends StatelessWidget {
  final GlobalKey<ScaffoldState> scaffoldKey;
  const _AppBar({required this.scaffoldKey});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      color: Colors.grey.shade200,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => scaffoldKey.currentState?.openDrawer(),
          ),

          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                hintText: 'Search',
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
                suffixIcon: const Icon(
                  Icons.search,
                  color: Colors.grey,
                  size: 18,
                ),
                filled: true,
                fillColor: Colors.black87,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              style: const TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),

          const SizedBox(width: 8),
          const Icon(Icons.notifications_none_outlined, size: 20),
          const SizedBox(width: 4),
        ],
      ),
    );
  }
}
