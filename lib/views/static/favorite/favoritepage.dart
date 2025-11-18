import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/tools/widget/tab_bar_widget.dart';
import 'package:villaverse/views/controller/tools_ctl.dart';
import 'package:villaverse/views/static/favorite/grid_item.dart';
import 'package:villaverse/views/static/favorite/list_item.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ToolsCtl>(
      init: ToolsCtl(),
      builder: (controller) {
        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            leading: Padding(
              padding: EdgeInsets.only(left: 15),
              child: Image.asset("assets/logo/symbol.png"),
            ),

            backgroundColor: Colors.white,
            title: const Text("Favorites"),
            actions: [
              IconButton(icon: Icon(Icons.search, size: 25), onPressed: () {}),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                const SizedBox(height: 10),
                const TabBarWidget(),
                const SizedBox(height: 10),

                // Header avec compteur et boutons de vue
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "32 favorites",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.normal,
                      ),
                    ),
                    Row(
                      children: [
                        // Bouton pour passer en vue liste
                        IconButton(
                          icon: const Icon(Icons.view_stream),
                          color: controller.isGrid ? Colors.grey : Colors.blue,
                          onPressed: () {
                            if (controller.isGrid) {
                              controller.toggleView(); // Passe en liste
                            }
                          },
                        ),
                        // Bouton pour passer en vue grille
                        IconButton(
                          icon: const Icon(Icons.space_dashboard),
                          color: controller.isGrid ? Colors.blue : Colors.grey,
                          onPressed: () {
                            if (!controller.isGrid) {
                              controller.toggleView(); // Passe en grille
                            }
                          },
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Contenu principal (grille ou liste)
                Expanded(
                  child: controller.isGrid
                      ? const FavoriteGridView()
                      : const FavoriteListView(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
