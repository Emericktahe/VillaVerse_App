import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Message {
  final int user;
  final String description;

  Message(this.user, this.description);
}

class ChatController extends GetxController {
  final TextEditingController controller = TextEditingController();
  final rand = Random();



  final List<Message> messages = [
    Message(0, "But I may not go if the weather is bad. So lets see the weather condition 😀"),
    Message(0, "I suppose I am."),
    Message(1, "Are you going to market today?"),
    Message(0, "I am good too"),
    Message(1, "I am fine, thank you. How are you? "),
    Message(1, "Hi,"),
    Message(0, "How are you today?"),
    Message(0, "Hello,"),
  ];

  void sendMessage() {
    if (controller.text.isEmpty) return;
    messages.insert(0, Message(rand.nextInt(2), controller.text));
    controller.clear();
    update();
  }
}

