import 'package:dokan_bazar/firebase_options.dart';
import 'package:dokan_bazar/my_app.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get/get.dart';
import 'core/widgets/cart/controllers/cart_controller.dart';
import 'core/widgets/favourite/controllers/favourite_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Get.lazyPut(() => CartController());
  Get.lazyPut(() => FavouriteController());
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MyApp(),
    ),
  );
}
