// ============================================================
// FICHIER: tools_ctl.dart
// CONTRÔLEUR PRINCIPAL POUR LES OUTILS ET DONNÉES
// ============================================================
import 'dart:io';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:villaverse/model/house_model.dart';
import 'package:villaverse/views/static/dash/sec_profile.dart';
import 'package:villaverse/views/static/explore/explore_page.dart';
import 'package:villaverse/views/static/favorite/favoritepage.dart';
import 'package:villaverse/views/static/message/message_page.dart';
import 'package:villaverse/views/static/profil/home_profile.dart';

class ToolsCtl extends GetxController {
  File? selectedImageFile;
  final picker = ImagePicker();
  bool isGrid = true;

  DateTime? date;
  String? selectedGender;
  int selectPage = 0;

  final List<Widget> pages = [
    HomeProfile(),
    ExplorePage(),
    FavoritePage(),
    MessagePage(),
    SecProfile(),
  ];

  Future<void> openGallery() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      selectedImageFile = File(image.path);
      update();
    }
  }

  void afficherDate(BuildContext context) async {
    DateTime? affDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (affDate != null) {
      date = affDate;
      update();
    }
  }

  String dateFormat() {
    if (date == null) return "Date of birth";
    final d = date!;
    return "${d.day}/${d.month}/${d.year}";
  }

  CountryCode pays = CountryCode(
    code: "CI",
    name: "Côte d'Ivoire",
    dialCode: "+225",
  );

  void updateCountry(CountryCode newCountry) {
    pays = newCountry;
    update();
  }

  String nomPays() => pays.name ?? "";
  String codePays() => pays.code ?? "";

  void setGender(String? gender) {
    selectedGender = gender;
    update();
  }

  void changeTab(int index) {
    selectPage = index;
    update();
  }

  final List<HouseModel> featuredHouses = [
    HouseModel(
      title: "Modernica Apartment",
      location: "Cocody, Abidjan",
      pricePerNight: 30,
      rating: 4.5,
      imagePath: "assets/batiment/bat6.jpg",
    ),
    HouseModel(
      title: "Luxury Villa",
      location: "Deux Plateaux, Abidjan",
      pricePerNight: 55,
      rating: 4.8,
      imagePath: "assets/batiment/bat5.jpg",
    ),
    HouseModel(
      title: "Studio Meublé",
      location: "Marcory, Abidjan",
      pricePerNight: 20,
      rating: 4.2,
      imagePath: "assets/batiment/bat4.jpg",
    ),
  ];

  void toggleLike(int index) {
    featuredHouses[index].isLiked = !featuredHouses[index].isLiked;
    update();
  }

  void toggleView() {
    isGrid = !isGrid;
    update();
  }
}
