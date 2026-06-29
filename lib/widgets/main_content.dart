import 'package:dashboard_assignment/widgets/banner_card.dart';
import 'package:dashboard_assignment/widgets/creater_card.dart';
import 'package:dashboard_assignment/widgets/performance_cart.dart';
import 'package:dashboard_assignment/widgets/project_card.dart';
import 'package:flutter/material.dart';

class MainContent extends StatelessWidget {
  const MainContent({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      color: Colors.grey.shade200,
      padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
      child: Column(
        children: [
          const SizedBox(height: 10),

          Expanded(
            child: Column(
              children: [
                Expanded(child: BannerCard()),

                const SizedBox(height: 10),

                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: ProjectCard(),
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: CreatorsCard(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Image.asset('assets/images/chart.png'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
