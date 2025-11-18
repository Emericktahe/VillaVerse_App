import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/icon_text_description.dart';

class DescriptionPage extends StatelessWidget {
  const DescriptionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Container(
            height: 390,
            width: 500,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/batiment/bat1.jpg"),
                fit: BoxFit.cover,
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(bottom: 300, left: 10),
                  child: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                    ),
                    child: IconButton(
                      onPressed: () => Get.back(),
                      icon: Icon(Icons.west, size: 25),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(bottom: 300, right: 10),
                  child: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: Colors.white,
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.favorite_outline, size: 25),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Modernica Apartment",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: 35,
                  width: 90,
                  padding: EdgeInsets.only(top: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.blueAccent,
                  ),
                  child: Text(
                    "Apartment",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    leading: Icon(Icons.star),
                    title: Text("4.7 (1,275 reviews)"),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(left: 16, right: 16),
            child: Row(
              children: [
                IconText(icon: Icons.hotel, label: "8 Beds"),
                SizedBox(width: 20),
                IconText(icon: Icons.bathtub, label: "3 Bath"),
                SizedBox(width: 20),
                IconText(icon: Icons.zoom_out_map, label: "2000 Sqft"),
              ],
            ),
          ),
          Divider(
            height: 20,
            thickness: 2,
            color: Colors.grey[300],
            indent: 20,
            endIndent: 20,
          ),
          ListTile(
            leading: Icon(Icons.person),
            title: Text("Hardi Patel"),
            subtitle: Text("Owner"),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.message, color: Colors.blueAccent),
                SizedBox(width: 10),
                Icon(Icons.call, color: Colors.blueAccent),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
