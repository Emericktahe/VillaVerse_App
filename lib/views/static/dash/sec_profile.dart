import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/menu_profile.dart';
import 'package:villaverse/views/static/dash/annexe/booking_page.dart';
import 'package:villaverse/views/static/dash/annexe/payment.dart';

class SecProfile extends StatelessWidget {
  const SecProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: EdgeInsets.only(left: 15),
          child: Image.asset("assets/logo/symbol.png"),
        ),

        backgroundColor: Colors.white,
        title: const Text("Profile"),
      ),
      body: Padding(
        padding: EdgeInsets.only(),
        child: ListView(
          children: [
            Padding(
              padding: EdgeInsetsGeometry.only(),
              child: SizedBox(
                height: 100,
                width: 100,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Ink(
                      padding: EdgeInsets.only(left: 150),
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      child: CircleAvatar(
                        radius: 50, // taille du cercle
                        backgroundImage: AssetImage("assets/image/profile.jpg"),
                        backgroundColor: Colors.transparent, // pas de fond
                      ),
                    ),

                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Transform.translate(
                        offset: Offset(30, 15),
                        child: MaterialButton(
                          onPressed: () {},
                          minWidth: 30,
                          height: 30,
                          textColor: Colors.white,
                          color: Colors.blue,
                          elevation: 2,
                          shape: CircleBorder(),
                          child: Icon(Icons.edit, size: 16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 150, top: 20),
              child: Text(
                "Andrew Ainsley",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: GestureDetector(
                onTap: () => Get.to(() => BookingPage()),
                child: MenuProfile(
                  icons: Icons.event_available,
                  label: "My Booking",
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 20),
              child: GestureDetector(
                onTap: () => Get.to(() => Payment()),
                child: MenuProfile(icons: Icons.credit_card, label: "Payments"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
