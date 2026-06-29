import 'package:dashboard_assignment/widgets/sidebar.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return const Drawer(width: 240, child: Sidebar());
  }
}
