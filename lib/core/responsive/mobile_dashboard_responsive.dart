import 'package:dashboard_assignment/widgets/drawer.dart';
import 'package:dashboard_assignment/widgets/mobile_main_content.dart';
import 'package:dashboard_assignment/widgets/right_panel.dart';
import 'package:flutter/material.dart';

// class MobileDashboardResponsive extends StatelessWidget {
//   const MobileDashboardResponsive({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

//     return Scaffold(
//       key: scaffoldKey,
//       drawer: const MyDrawer(),
//       body: SafeArea(
//         child: Column(
//           children: [
//             _AppBar(scaffoldKey: scaffoldKey),
//             Expanded(
//               child: Row(
//                 children: [
//                   Expanded(child: MobileMainContent()),

//                   size.width < 915 && size.width > 600
//                       ? Expanded(
//                           child: SizedBox(width: 110, child: RightPanel()),
//                         )
//                       : SizedBox(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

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
        child: SingleChildScrollView(
          child: Column(
            children: [
              _AppBar(scaffoldKey: scaffoldKey),

              if (size.width > 600)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 1, child: MobileMainContent()),

                    const SizedBox(width: 16),

                    Expanded(flex: 1, child: RightPanel()),
                  ],
                )
              else
                MobileMainContent(),
            ],
          ),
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
