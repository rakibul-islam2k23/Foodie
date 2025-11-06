import 'package:e_commerce/views/HomeViews/BasketViews/basket_item_screen.dart';
import 'package:e_commerce/views/HomeViews/HeartItemViews/heart_item_screen.dart';

import 'package:e_commerce/widgets/item_list_one.dart';
import 'package:e_commerce/widgets/item_list_two.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final width = size.width;
    final height = size.height;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;
    final double fontScale = isLandscape ? width * 0.015 : width * 0.045;
    final double paddingScale = isLandscape ? width * 0.02 : width * 0.04;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.all(10),
          child: Image.asset(
            "assets/images/menu.png",
            height: isLandscape ? 20 : 25,
          ),
        ),
        actions: [
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return HeartItemScreen();
                  },
                ),
              );
            },
            child: Image.asset(
              "assets/images/heart_fill.png",
              height: isLandscape ? 30 : 40,
              width: isLandscape ? 30 : 40,
            ),
          ),
          SizedBox(width: width * 0.02),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return BasketItemScreen();
                  },
                ),
              );
            },
            child: Image.asset(
              "assets/images/basket.png",
              height: isLandscape ? 30 : 40,
              width: isLandscape ? 30 : 40,
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(paddingScale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: isLandscape ? width * 0.5 : width * 0.8,
              child: Text(
                "Hello Tony, What fruit salad combo do you want today?",
                style: TextStyle(
                  fontFamily: "FontMain",
                  fontWeight: FontWeight.w500,
                  fontSize: fontScale + 4,
                  color: Colors.black87,
                ),
              ),
            ),

            SizedBox(height: isLandscape ? height * 0.02 : height * 0.03),
            Row(
              children: [
                Expanded(
                  flex: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(.08),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: TextFormField(
                      textAlignVertical: TextAlignVertical.center,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: fontScale + 2,
                        fontFamily: "FontMain",
                      ),
                      decoration: InputDecoration(
                        hintText: "Search for fruit combo",
                        border: InputBorder.none,
                        hintStyle: TextStyle(
                          color: Colors.black.withOpacity(.5),
                          fontSize: fontScale + 2,
                          fontFamily: "FontMain",
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.black.withOpacity(.5),
                          size: fontScale * 1.8,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: width * 0.02),
                Flexible(
                  flex: 1,
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Image.asset(
                      "assets/images/more.png",
                      height: isLandscape ? 28 : 36,
                    ),
                  ),
                ),
              ],
            ),

            SizedBox(height: isLandscape ? height * 0.03 : height * 0.04),

            Text(
              "Recommended Combo",
              style: TextStyle(
                color: const Color(0xFF27214D),
                fontSize: fontScale + 6,
                fontFamily: "FontMain",
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: height * 0.02),
            SizedBox(
              height: isLandscape ? height * 0.55 : height * 0.28,
              child: const ItemListOne(),
            ),

            SizedBox(height: 30),

            DefaultTabController(
              length: 4,
              initialIndex: 0,
              child: Column(
                children: [
                  TabBar(
                    labelColor: Color(0xFFFFA451),
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: Color(0xFFFFA451),
                    dividerColor: Colors.white,
                    indicatorAnimation: TabIndicatorAnimation.elastic,
                    isScrollable: false,
                    tabs: [
                      Tab(text: 'Hottest'),
                      Tab(text: 'Popular'),
                      Tab(text: 'New Combo'),
                      Tab(text: 'Top'),
                    ],
                  ),

                  SizedBox(
                    height: isLandscape ? height * 0.55 : height * 0.28,
                    child: TabBarView(
                      children: [
                        ItemListTwo(),
                        Text("Two"),
                        Text("Three"),
                        Text("Four"),
                      ],
                    ),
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
