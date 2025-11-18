import 'package:flutter/material.dart';

class Notify extends StatelessWidget {
  const Notify({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Notification")),
      body: ListView.builder(
        padding: EdgeInsets.only(top: 10, left: 10, right: 10, bottom: 10),
        itemCount: 10,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(bottom: 10),
            height: 130,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.notifications, color: Colors.blue),
                  title: Text("Booking Succesfull"),
                  subtitle: Text("20 Dec, 2022 | 20:49 PM"),
                  trailing: Padding(
                    padding: EdgeInsets.only(bottom: 15),
                    child: Container(
                      height: 30,
                      width: 60,
                      decoration: BoxDecoration(
                        color: Colors.blue,
                        borderRadius: BorderRadius.circular(50),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(top: 5, left: 12),
                        child: Text(
                          "New",
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    "Nous sommes ravis de vous accueillir sur notre site, conçu pour vous offrir une expérience fluide, moderne et intuitive.",
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
