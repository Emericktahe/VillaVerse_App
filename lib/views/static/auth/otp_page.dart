import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:otp_pin_field/otp_pin_field.dart';
import 'package:villaverse/views/static/profil/home_menu.dart';

class OtpPage extends StatelessWidget {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Create New PIN")),
      body: Padding(
        padding: EdgeInsets.all(2),
        child: Column(
          children: [
            Text(
              "Add a Pin number to make your account \n more secure",
              style: TextStyle(fontSize: 14),
              textAlign: TextAlign.center,
            ),
            Expanded(
              child: OtpPinField(
                onSubmit: (Text) {
                  print("Entrer le text");
                },
                onChange: (Text) {
                  print('Enter on change pin is ');
                },
                otpPinFieldStyle: OtpPinFieldStyle(),
                fieldWidth: 80,
                fieldHeight: 60,
                maxLength: 4,
                otpPinFieldDecoration:
                    OtpPinFieldDecoration.defaultPinBoxDecoration,
                showCustomKeyboard: true,
              ),
            ),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(5),
              margin: EdgeInsets.only(right: 10, left: 10, bottom: 30),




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
          ],
        ),
      ),
    );
  }
}
