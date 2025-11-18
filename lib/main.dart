import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:villaverse/views/static/welcome/loading.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // mise en page

  runApp(GetMaterialApp(home: LoadingPage()));
}
