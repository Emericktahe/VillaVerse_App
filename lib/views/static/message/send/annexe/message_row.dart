import 'package:flutter/material.dart';
import 'package:villaverse/views/controller/message_chat_ctl.dart';

class MessageRow extends StatelessWidget {
  final Message message;
  final bool current;
  const MessageRow({super.key, required this.message, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: current
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      crossAxisAlignment: current
          ? CrossAxisAlignment.end
          : CrossAxisAlignment.start,
      children: [
        SizedBox(width: current ? 10.0 : 10.0),
        if (!current) ...[const SizedBox(width: 5.0)],
        Container(
          padding: const EdgeInsets.only(bottom: 5, right: 5),
          child: Column(
            crossAxisAlignment: current
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                constraints: BoxConstraints(
                  minHeight: 40,
                  maxHeight: 250,
                  maxWidth: MediaQuery.of(context).size.width * 0.7,
                  minWidth: MediaQuery.of(context).size.width * 0.1,
                ),
                decoration: BoxDecoration(
                  color: current ? Colors.blue : Colors.grey[300],
                  borderRadius: current
                      ? const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        )
                      : const BorderRadius.only(
                          topLeft: Radius.circular(20),
                          bottomRight: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: 15,
                    top: 10,
                    bottom: 5,
                    right: 5,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: current
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: <Widget>[
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Text(
                          message.description,
                          style: TextStyle(
                            color: current ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.done_all,
                        color: current ? Colors.white : Colors.grey,
                        size: 14,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "2:02",
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.black.withOpacity(0.5),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: current ? 10.0 : 10.0),
      ],
    );
  }
}
