import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/static/message/send/message_chat.dart';

class MessageActive extends StatelessWidget {
  const MessageActive({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () => Get.to(() => ChatTwoPage()), // Correction ici
          child: ListTile(
            leading: CircleAvatar(
              radius: 25,
              backgroundImage: AssetImage("assets/image/profile.jpg"),
            ),
            title: const Text("Emma jhonson"),
            subtitle: const Text("Yes, I am. What's up?"),
            trailing: Column(
              children: [
                const Text("11:31"),
                Container(
                  margin: const EdgeInsets.only(top: 10),
                  padding: const EdgeInsets.only(top: 2),
                  height: 20,
                  width: 20,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: Colors.blue,
                  ),
                  child: const Text(
                    "4",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
