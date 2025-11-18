import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/controller/loading_ctl/loading_ctl.dart';


class LoadingPage extends StatelessWidget {
  final LoadingController controller = Get.put(LoadingController());

  LoadingPage({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo/logo.png',
              width: 200,
              height: 200,
            ),
            const SizedBox(height: 30),
            const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurple),
              strokeWidth: 5,
            ),
            const SizedBox(height: 20),
            const Text(
              'Chargement en cours...',
              style: TextStyle(
                fontSize: 18,
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}