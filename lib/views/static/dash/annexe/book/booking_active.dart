import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/controller/tools_ctl.dart';

class BookingActive extends StatelessWidget {
  const BookingActive({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ToolsCtl>(
      builder: (ctl) {
        return ListView.builder(
          padding: const EdgeInsets.all(5),
          itemCount: ctl.featuredHouses.length,
          itemBuilder: (context, index) {
            final house = ctl.featuredHouses[index];
            return Container(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.grey[200],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Image avec rating
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Stack(
                          children: [
                            Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                image: DecorationImage(
                                  image: AssetImage(house.imagePath),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            Positioned(
                              top: 8,
                              right: 8,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(15),
                                  color: Colors.white,
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Colors.amber,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      house.rating.toString(),
                                      style: const TextStyle(fontSize: 14),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Informations textuelles
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 30),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                house.title,
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                house.location,
                                style: const TextStyle(
                                  color: Colors.black54,
                                  fontSize: 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Text(
                                    "\$${house.pricePerNight}/ night",
                                    style: const TextStyle(
                                      color: Colors.blueAccent,
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Container(
                                    height: 27,
                                    width: 50,
                                    padding: EdgeInsets.only(top: 3, left: 10),

                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      "Paid",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    color: Colors.grey, // couleur du trait
                    thickness: 1, // épaisseur
                    indent: 20, // marge à gauche
                    endIndent: 20, // marge à droite
                  ),
                  Padding(
                    padding: EdgeInsets.only(),
                    child: Container(
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 50,
                            width: 160,
                            padding: EdgeInsets.only(top: 15, left: 50),

                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.blue,
                            ),
                            child: Text(
                              "Details",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                          Container(
                            height: 50,
                            width: 160,
                            padding: EdgeInsets.only(top: 15, left: 50),
                            decoration: BoxDecoration(
                              border: BoxBorder.all(color: Colors.blue),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "E-Receipt",
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
