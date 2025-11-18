import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/social_bouton.dart';
import 'package:villaverse/tools/widget/textfield.dart';
import 'package:villaverse/views/static/auth/sign_page.dart';
import 'package:villaverse/views/static/profil/home_menu.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});
  final ValueNotifier<bool> rememberMe = ValueNotifier<bool>(false);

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
              decoration: BoxDecoration(),
              child: Image.asset("assets/image/login.jpg"),
            ),
            Text(
              "Login to your Account",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            CustomTextField(icon: Icons.mail, hintText: "Email"),
            SizedBox(height: 10),
            CustomTextField(
              icon: Icons.lock,
              hintText: "Password",
              obscureText: true,
              suffixIcon: Icon(Icons.visibility),
            ),

            ValueListenableBuilder<bool>(
              valueListenable: rememberMe,
              builder: (context, value, _) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: 20,
                      ), // décalage de 10 pixels vers la gauche
                      child: Text(
                        'Remember Me',
                        style: TextStyle(fontSize: 14),
                      ),
                    ),
                    Transform.scale(
                      scale: 0.75,
                      child: Switch(
                        value: value,
                        onChanged: (newValue) => rememberMe.value = newValue,
                        activeColor: Colors.blue,
                      ),
                    ),
                  ],
                );
              },
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.only(right: 10, left: 10),

              child: ElevatedButton(
                onPressed: () => Get.to(() => HomeMenu()),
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
              padding: EdgeInsets.only(left: 220),

              child: TextButton(
                onPressed: () {},
                child: Text(
                  "Forget Password?",
                  style: TextStyle(color: Colors.blue[900]),
                  textAlign: TextAlign.left,
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: Divider(
                    color: Colors.grey,
                    thickness: 2,
                    endIndent: 5,
                    indent: 60,
                  ),
                ),
                Text("Or continue with"),
                Expanded(
                  child: Divider(
                    color: Colors.grey,
                    thickness: 2,
                    endIndent: 60,
                    indent: 5,
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SocialButton(image: "assets/logo/facebook.png"),
                SocialButton(image: "assets/logo/google.png"),
                SocialButton(image: "assets/logo/apple.png"),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(left: 100, top: 40),

              child: Row(
                children: [
                  Text("Already have an Account?"),
                  TextButton(
                    onPressed: () => Get.to(() => SignPage()),
                    child: Text(
                      "Sign up",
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
