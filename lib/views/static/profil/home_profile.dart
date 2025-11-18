import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/textfield.dart';
import 'package:villaverse/views/static/profil/part_home/featured_part.dart';
import 'package:villaverse/views/static/profil/part_home/notify.dart';
import 'package:villaverse/views/static/profil/part_home/recommendation_part.dart';

class HomeProfile extends StatelessWidget {
  const HomeProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.all(2),
        children: [
          AppBar(
            backgroundColor: Colors.white,
            leading: Padding(
              padding: EdgeInsets.only(left: 5),
              child: CircleAvatar(
                backgroundColor: Colors.amber,
                backgroundImage: AssetImage("assets/image/profile.jpg"),
              ),
            ),
            title: ListTile(
              title: Text("Good Morning 👋"),
              subtitle: Text("Mattew Andrew"),
            ),
            actions: [
              Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50),
                  color: const Color.fromARGB(255, 239, 241, 242),
                  border: BoxBorder.all(
                    color: const Color.fromARGB(255, 187, 186, 186),
                    width: 2,
                  ),
                ),
                child: IconButton(
                  onPressed: () => Get.to(() => Notify()),
                  icon: Icon(Icons.notifications, size: 25),
                ),
              ),
              SizedBox(width: 10),
            ],
          ),
          SizedBox(height: 10),

          CustomTextField(
            hintText: "Search",
            icon: Icons.search,
            suffixIcon: IconButton(icon: Icon(Icons.tune), onPressed: () {}),
            color: Colors.grey[200],
          ),
          SizedBox(height: 5),
          FeaturedPart(),
          SizedBox(height: 10),
          RecommendationPart(),
        ],
      ),
    );
  }
}
