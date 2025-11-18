import 'package:flutter/material.dart';

class MessageCompleted extends StatelessWidget {
  const MessageCompleted({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 20,
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(
            radius: 25,
            backgroundImage: AssetImage("assets/image/profile.jpg"),
          ),
          title: Text("Emma jhonson"),
          subtitle: Text("Outgoing video call | 2025-08-29 \n10:53:58.962825"),
          trailing: Icon(Icons.call, color: Colors.blue),
        );
      },
    );
  }
}
