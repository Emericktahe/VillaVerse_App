import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:like_button/like_button.dart';

class RecommendationPage extends StatelessWidget {
  const RecommendationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Our Recommendation")),
      body: Padding(
        padding: EdgeInsets.all(2),
        child: Column(
          children: [
            DefaultTabController(
              initialIndex: 0,
              length: 4,

              child: ButtonsTabBar(
                contentPadding: EdgeInsets.only(left: 25, right: 25),
                backgroundColor: Colors.blue[600],
                unselectedBackgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                unselectedLabelStyle: TextStyle(
                  color: Colors.blue[600],
                  fontWeight: FontWeight.bold,
                ),
                borderWidth: 1,
                unselectedBorderColor: Colors.blue,
                borderColor: Colors.blue,
                radius: 100,
                tabs: const [
                  Tab(text: " All", icon: Icon(Icons.check_box)),
                  Tab(text: " House", icon: Icon(Icons.house)),
                  Tab(text: "Villa", icon: Icon(Icons.villa)),
                  Tab(text: "Apartements", icon: Icon(Icons.apartment)),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.all(5),
                children: [
                  GridView.builder(
                    padding: EdgeInsets.only(bottom: 100),
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.74,
                    ),
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          color: Colors.grey[200],
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Container(
                                height: 170,
                                width: 170,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(28),
                                  image: DecorationImage(
                                    image: AssetImage(
                                      "assets/batiment/bat2.jpg",
                                    ),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.only(
                                    top: 12,
                                    left: 102,
                                    bottom: 130,
                                    right: 15,
                                  ),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      color: Colors.white,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.star,
                                          size: 22,
                                          color: Colors.amber,
                                        ),
                                        Text(
                                          "4.5",
                                          style: TextStyle(fontSize: 16),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 15, top: 3),

                              child: Text(
                                "Modernica Apartment",
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 85),

                              child: Text(
                                "New York,US",
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: 14,
                                ),
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.only(left: 10, right: 25),

                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "\$30/ night",
                                    style: TextStyle(
                                      color: Colors.blueAccent,
                                      fontSize: 14,
                                    ),
                                  ),
                                  LikeButton(
                                    padding: EdgeInsets.only(
                                      bottom: 12,
                                      right: 2,
                                    ),
                                    size: 14,
                                    likeBuilder: (isLiked) {
                                      return Icon(
                                        isLiked
                                            ? Icons.favorite
                                            : Icons.favorite_border,
                                        color: isLiked
                                            ? Colors.black
                                            : Colors.black,
                                        size: 30,
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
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
