import 'package:flutter/material.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:villaverse/views/controller/message_chat_ctl.dart';

class BottomBar extends StatelessWidget {
  const BottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ChatController>(
      builder: (ctl) {
        return Container(
          height: 100,
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 20.0),
          child: Row(
            children: [
              Padding(
                padding: EdgeInsets.only(bottom: 15),
                child: Container(
                  width: 300,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.grey[300],
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 10),

                      Icon(Icons.mood, color: Colors.blue, size: 25),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          textInputAction: TextInputAction.send,
                          controller: ctl.controller,
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            enabledBorder: InputBorder.none,
                            focusedBorder: InputBorder.none,
                            hintText: "Type a message",
                          ),
                          onEditingComplete: ctl.sendMessage,
                        ),
                      ),
                      Row(
                        children: [
                          Icon(Icons.attach_file, size: 25, color: Colors.blue),
                          Icon(
                            Icons.photo_camera,
                            size: 25,
                            color: Colors.blue,
                          ),
                          SizedBox(width: 10),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(left: 10, bottom: 10),
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  color: Colors.blue,
                ),
                child: IconButton(
                  icon: const Icon(Icons.send, size: 30),
                  color: Colors.white,

                  onPressed: ctl.sendMessage,
                ),
              ),

              // Expanded(
              // child: TextField(
              //   textInputAction: TextInputAction.send,
              //   controller: ctl.controller,
              //   decoration: InputDecoration(
              //     contentPadding: const EdgeInsets.symmetric(
              //       vertical: 10.0,
              //       horizontal: 30.0,
              //     ),
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(20.0),
              //     ),
              //     hintText: "Aa",
              //   ),
              //   onEditingComplete: ctl.sendMessage,
              // ),
              // ),
            ],
          ),
        );
      },
    );
  }
}
