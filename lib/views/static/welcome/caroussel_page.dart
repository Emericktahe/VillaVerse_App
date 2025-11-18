import 'package:cupertino_onboarding/cupertino_onboarding.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/static/auth/login_page.dart';

class CarousselPage extends StatelessWidget {
  const CarousselPage({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoOnboarding(
      scrollPhysics: ScrollPhysics(),
      bottomButtonChild: Text("Next"),
      bottomButtonBorderRadius: BorderRadius.circular(50),
      bottomButtonColor: Colors.blue[900],
      onPressedOnLastPage: () => Get.to(() => LoginPage()),
      pages: [
        // To create What's New page like Calendar or Translator
        // examples in the readme, use `WhatsNewPage` widget:

        // Actual code from the Calendar example:
        WhatsNewPage(
          title: Container(
            height: 400,
            width: 400,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Color(0xFF234bc5), width: 5),

              image: DecorationImage(
                image: AssetImage("assets/batiment/bat1.jpg"),
              ),
            ),
          ),

          features: [
            // Feature's type must be `WhatsNewFeature`
            Text(
              "Thousands of the \n best real estete at\n afordable prices.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, color: Colors.blue[900]),
            ),
          ],
        ),

        WhatsNewPage(
          title: Container(
            height: 400,
            width: 400,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Color(0xFF234bc5), width: 5),

              image: DecorationImage(
                image: AssetImage("assets/batiment/bat2.jpg"),
              ),
            ),
          ),

          features: [
            // Feature's type must be `WhatsNewFeature`
            Text(
              "Book a real estate \n quickly and easily\n with one click",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, color: Colors.blue[900]),
            ),
          ],
        ),
        WhatsNewPage(
          title: Container(
            height: 400,
            width: 400,
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Color(0xFF234bc5), width: 5),

              image: DecorationImage(
                image: AssetImage("assets/batiment/bat5.jpg"),
              ),
            ),
          ),

          features: [
            // Feature's type must be `WhatsNewFeature`
            Text(
              "Let's find the real \n estate that suits you\n right now !",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, color: Colors.blue[900]),
            ),
          ],
        ),
      ],
    );
  }
}
