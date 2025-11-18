import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/static/welcome/caroussel_page.dart';

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(2),
        child: Column(
          spacing: 3,
          children: [
            Row(
              children: [
                SizedBox(width: 50),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat2.jpg"),
                    ),
                  ),
                ),
                SizedBox(width: 50, height: 50),
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(70),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat3.jpg"),
                    ),
                  ),
                ),
              ],
            ),

            Row(
              spacing: 1,
              children: [
                SizedBox(width: 10),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat5.jpg"),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat6.jpg"),
                    ),
                  ),
                ),
                SizedBox(width: 30),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat2.jpg"),
                    ),
                  ),
                ),
              ],
            ),

            Row(
              children: [
                SizedBox(width: 50),
                Container(
                  width: 130,
                  height: 130,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat3.jpg"),
                    ),
                  ),
                ),
                SizedBox(width: 50, height: 50),
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(50),
                    image: DecorationImage(
                      image: AssetImage("assets/batiment/bat2.jpg"),
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Text(
              "Welcome to",
              style: TextStyle(fontSize: 30, color: Color(0xFF234bc5)),
            ),
            Text(
              "Reuse! 👋",
              style: TextStyle(fontSize: 30, color: Color(0xFF234bc5)),
            ),
            TextButton.icon(
              onPressed: () => Get.to(() => CarousselPage()),
              label: Text("Next"),
              icon: Icon(Icons.navigate_next),
              style: TextButton.styleFrom(
                foregroundColor: Color(
                  0xFF234bc5,
                ), // Couleur du texte ET de l'icône
              ),
            ),
            SizedBox(height: 100),
            Text("The best real estate application to complete"),
            Text("your life and family."),
          ],
        ),
      ),
    );
  }
}
