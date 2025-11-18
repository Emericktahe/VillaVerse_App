import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';

class TabBarWidget extends StatelessWidget {
  const TabBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return         DefaultTabController(
          initialIndex: 0,
          length: 4,
          child: Column(
            children: [
              ButtonsTabBar(
                contentPadding: const EdgeInsets.symmetric(horizontal: 25),
                backgroundColor: Colors.blue[600],
                unselectedBackgroundColor: Colors.white,
                labelStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  color: Colors.blue[600],
                  fontWeight: FontWeight.bold,
                ),
                borderWidth: 1,
                unselectedBorderColor: Colors.blue,
                borderColor: Colors.blue,
                radius: 100,
                tabs: const [
                  Tab(text: " All", icon: Icon(Icons.check_box)),
                  Tab(text: " House", icon: Icon(Icons.house)),
                  Tab(text: " Villa", icon: Icon(Icons.villa)),
                  Tab(text: " Apartments", icon: Icon(Icons.apartment)),
                ],
              )]));
  }
}