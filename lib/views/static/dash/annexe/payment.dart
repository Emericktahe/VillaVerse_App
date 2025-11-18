import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/controller/payment_ctl.dart';

class Payment extends StatelessWidget {
  const Payment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text("Payment Method"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            // Liste dynamique
            Expanded(
              child: GetBuilder<PaymentController>(
                init: PaymentController(),
                builder: (ctl) {
                  return ListView.builder(
                    itemCount: 4,
                    itemBuilder: (context, index) {
                      final isSelected = ctl.selectedIndex == index;

                      return GestureDetector(
                        onTap: () => ctl.selectCard(index),
                        child: Container(
                          margin: const EdgeInsets.only(top: 10),
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: Colors.grey[300],
                            border: Border.all(
                              color: isSelected
                                  ? Colors.blue
                                  : Colors.transparent,
                              width: 2,
                            ),
                          ),
                          child: ListTile(
                            leading: Image.asset(
                              "assets/logo/google.png",
                              height: 30,
                              width: 30,
                            ),
                            title: const Text("**** **** 1452"),
                            trailing: Text(
                              "Connected",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            // Bouton statique
            Container(
              margin: const EdgeInsets.only(top: 10, bottom: 10),
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                color: Colors.blue,
              ),
              alignment: Alignment.center,
              child: const Text(
                "Add New Card",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
