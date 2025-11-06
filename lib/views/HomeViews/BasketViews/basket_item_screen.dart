import 'package:e_commerce/widgets/basket_sample_screen.dart';
import 'package:e_commerce/widgets/custom_back.dart';
import 'package:flutter/material.dart';

class BasketItemScreen extends StatelessWidget {
  const BasketItemScreen({super.key});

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
                    "My Basket",
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: BasketSampleScreen(),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                SizedBox(
                  width: width * .4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: "FontMain",
                        ),
                      ),
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/price.png",
                            height: 20,
                            width: 20,
                            color: Colors.black,
                          ),
                          SizedBox(width: 5),
                          Text(
                            "20000",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 24,
                              fontFamily: "FontMain",
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  width: width * .5,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Color(0xFFFFA451),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Center(
                    child: Text(
                      "Checkout",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontFamily: "FontMain",
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
