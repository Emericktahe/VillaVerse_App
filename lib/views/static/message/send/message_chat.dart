import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/controller/message_chat_ctl.dart';
import 'package:villaverse/views/static/message/send/annexe/bottom_bar.dart';
import 'package:villaverse/views/static/message/send/annexe/message_row.dart';

class ChatTwoPage extends StatelessWidget {
  static const String path = "lib/src/pages/misc/chat2.dart";

  const ChatTwoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      init: ChatController(),
      builder: (ctl) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            actionsPadding: EdgeInsets.only(right: 20),
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: Icon(Icons.arrow_back_ios),
              onPressed: () => Get.back(),
            ),
            title: ListTile(
              leading: CircleAvatar(
                radius: 25,
                backgroundImage: AssetImage("assets/image/profile.jpg"),
              ),
              title: Text("Alex Jhon"),
            ),
            actions: [
              Icon(Icons.call, size: 25, color: Colors.black),
              SizedBox(width: 10),
              Icon(Icons.videocam, size: 25, color: Colors.black),
            ],
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10.0),
                  reverse: true,
                  itemCount: ctl.messages.length,
                  itemBuilder: (BuildContext context, int index) {
                    Message m = ctl.messages[index];
                    return MessageRow(message: m, current: m.user == 0);
                  },
                ),
              ),
              BottomBar(),
            ],
          ),
        );
      },
    );
  }

  /// Barre d’envoi de message

  /// Bulle de message
}
