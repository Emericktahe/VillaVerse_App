import 'package:flashy_tab_bar2/flashy_tab_bar2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/controller/tools_ctl.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ToolsCtl>(
      init: ToolsCtl(),
      builder: (ctl) {
        return Scaffold(
          body: ctl.pages[ctl.selectPage],
          bottomNavigationBar: FlashyTabBar(
            selectedIndex: ctl.selectPage,
            onItemSelected: (index) => ctl.changeTab(index),
            iconSize: 25,
            items: [
              FlashyTabBarItem(
                icon: Icon(Icons.home, color: Colors.blueAccent),
                title: Text('Home'),
              ),
              FlashyTabBarItem(
                icon: Icon(Icons.search, color: Colors.blueAccent),
                title: Text('Explore'),
              ),
              FlashyTabBarItem(
                icon: Icon(Icons.favorite_border, color: Colors.blueAccent),
                title: Text('Favorite'),
              ),
              FlashyTabBarItem(
                icon: Icon(Icons.message, color: Colors.blueAccent),
                title: Text('Message'),
              ),
              FlashyTabBarItem(
                icon: Icon(Icons.person, color: Colors.blueAccent),
                title: Text('Profile'),
              ),
            ],
          ),
        );
      },
    );
  }
}
