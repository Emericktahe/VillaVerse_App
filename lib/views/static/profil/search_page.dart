import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:flutter/material.dart';
import 'package:local_hero_transform/local_hero_transform.dart';

class SearchPage extends StatelessWidget {
  final TabController? tabController;
  const SearchPage({super.key, this.tabController});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: SizedBox(
          height: 50,
          child: TextField(
            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              hintText: "Recherche produit",
              filled: true,
              fillColor: Colors.grey[200],
              prefixIcon: const Icon(
                Icons.search,
                size: 30,
                color: Colors.grey,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              suffixIcon: IconButton(
                onPressed: () {},
                icon: Icon(Icons.tune, color: Colors.grey),
              ),
            ),
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ),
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
              child: LocalHeroViews(
                onPressedCard: (index) {
                  // Gestion du clic
                },
                tabController: tabController!,
                textDirection: TextDirection.ltr,
                itemCount: 2,
                itemsModel: (index) => ItemsModel(
                  name: const Text("bonjour"),
                  title: const Text("bonjour"),
                  subTitle: const Text("franc"),
                  favoriteIconButton: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.add),
                  ),
                  subTitleIcon: const Icon(
                    Icons.location_on_outlined,
                    color: Color(0xFF95979A),
                    size: 10,
                  ),
                  image: DecorationImage(
                    image: AssetImage(
                      "assets/batiment/bat1.jpg",
                    ), // Utilisez AssetImage
                    fit: BoxFit.cover, // Ajoutez un fit
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
