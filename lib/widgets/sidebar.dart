import 'package:dashboard_assignment/core/theme/app_colors.dart';
import 'package:dashboard_assignment/widgets/sidebar_menu_item.dart';
import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      // padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Image.network(
            height: 60,
            'https://images.yourstory.com/cs/images/companies/1631319343360-1708340600865.jpg?fm=auto&ar=1%3A1&mode=fill&fill=solid&fill-color=fff&format=auto&w=1920&q=85',
          ),

          Divider(),

          const SizedBox(height: 5),

          CircleAvatar(
            radius: 35,
            backgroundColor: AppColors.darkBlue,
            backgroundImage: NetworkImage(
              'https://t4.ftcdn.net/jpg/11/66/06/77/360_F_1166067709_2SooAuPWXp20XkGev7oOT7nuK1VThCsN.jpg',
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Pooja Mishra",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          Container(
            padding: EdgeInsets.symmetric(horizontal: 30, vertical: 3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),

              border: Border.all(color: Colors.grey),
            ),
            child: const Text("Admin"),
          ),

          const SizedBox(height: 10),
          Divider(),

          const SizedBox(height: 15),

          SidebarMenuItem(icon: Icons.home, title: "Home", selected: true),

          SidebarMenuItem(
            icon: Icons.people,
            title: "Employees",
            selected: false,
          ),

          SidebarMenuItem(
            icon: Icons.fact_check,
            title: "Attendance",
            selected: false,
          ),

          SidebarMenuItem(
            icon: Icons.calendar_month,
            title: "Summary",
            selected: false,
          ),

          SidebarMenuItem(
            icon: Icons.info_outline,
            title: "Information",
            selected: false,
          ),

          const Spacer(),

          SidebarMenuItem(
            icon: Icons.settings,
            title: "Setting",
            selected: false,
          ),

          SidebarMenuItem(icon: Icons.logout, title: "Logout", selected: false),
        ],
      ),
    );
  }
}
