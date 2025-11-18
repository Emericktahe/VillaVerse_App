import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/textfield.dart';
import 'package:villaverse/views/static/auth/fill_profil.dart';

class SignPage extends StatelessWidget {
  const SignPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: EdgeInsets.all(2),
        child: ListView(
          children: [
            Container(
              height: 250,
              decoration: BoxDecoration(color: Colors.white),
              child: Image.asset("assets/image/create_profil.png"),
            ),
            Text(
              "Create to your Account",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Email",
                style: TextStyle(color: Colors.black, fontSize: 16),
                textAlign: TextAlign.left,
              ),
            ),
            CustomTextField(icon: Icons.mail, hintText: "Email"),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Password",
                style: TextStyle(color: Colors.black, fontSize: 16),
                textAlign: TextAlign.left,
              ),
            ),
            CustomTextField(
              icon: Icons.lock,
              hintText: "Password",
              suffixIcon: Icon(Icons.visibility),
            ),

            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.only(left: 20),
              child: Text(
                "Conform Password",
                style: TextStyle(color: Colors.black, fontSize: 16),
                textAlign: TextAlign.left,
              ),
            ),
            CustomTextField(
              icon: Icons.person,
              hintText: "Conform Password",
              suffixIcon: Icon(Icons.visibility),
            ),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.only(right: 10, left: 10, top: 30),

              child: ElevatedButton(
                onPressed: () => Get.to(() => FillProfil()),
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  backgroundColor: Colors.blue[900],
                  elevation: 5,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                child: Text(
                  "Continue",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.only(left: 100, top: 40),

              child: Row(
                children: [
                  Text("Already have an Account?"),
                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "Sign in",
                      style: TextStyle(color: Colors.blue[900]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
