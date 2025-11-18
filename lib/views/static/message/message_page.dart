import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/controller/tools_ctl.dart';
import 'package:villaverse/views/static/message/message_active.dart';
import 'package:villaverse/views/static/message/message_completed.dart';

class MessagePage extends StatelessWidget {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ToolsCtl>(
      init: ToolsCtl(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: EdgeInsets.only(left: 15),
              child: Image.asset("assets/logo/symbol.png"),
            ),

            backgroundColor: Colors.white,
            title: const Text("Messages"),
            actions: [
              IconButton(icon: Icon(Icons.search, size: 25), onPressed: () {}),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(10),
            child: DefaultTabController(
              length: 2,
              initialIndex: 0,
              child: Column(
                children: [
                  const TabBar(
                    indicatorSize: TabBarIndicatorSize.tab,
                    labelColor: Colors.blue,
                    indicatorColor: Colors.blue,
                    unselectedLabelColor: Colors.black,
                    labelStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    tabs: [
                      Tab(text: 'Actives'),
                      Tab(text: 'Completed'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [MessageActive(), MessageCompleted()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
