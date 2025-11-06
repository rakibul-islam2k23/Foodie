import 'package:device_preview/device_preview.dart';
import 'package:e_commerce/Controllers/item_one_controller.dart';
import 'package:e_commerce/views/HomeViews/home_screen.dart';
import 'package:e_commerce/views/SplashViews/splash_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ItemOneController()),
      ],
      child: MaterialApp(
        home: SplashScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
