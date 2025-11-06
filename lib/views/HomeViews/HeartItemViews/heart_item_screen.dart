import 'package:e_commerce/widgets/custom_back.dart';
import 'package:e_commerce/widgets/favorite_sample_screen.dart';
import 'package:flutter/material.dart';

class HeartItemScreen extends StatelessWidget {
  const HeartItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.sizeOf(context);
    var width = mediaQuery.width;
    var height = mediaQuery.height;
    return Scaffold(
      body: Column(
        children: [
          Container(
            height: height * .2,
            width: width,
            decoration: BoxDecoration(color: Color(0xFFFFA451)),
            child: Row(
              children: [
                CustomBack(),
                Center(
                  child: Text(
                    "My Favorite",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: FavoriteSampleScreen(),
            ),
          ),
        ],
      ),
    );
  }
}
