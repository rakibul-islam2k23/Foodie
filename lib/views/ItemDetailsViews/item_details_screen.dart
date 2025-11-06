import 'package:e_commerce/Controllers/item_one_controller.dart';
import 'package:e_commerce/widgets/custom_back.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

class ItemDetailsScreen extends StatelessWidget {
  final String title;
  final String image;
  final int price;
  const ItemDetailsScreen({
    super.key,
    required this.title,
    required this.image,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.sizeOf(context);
    var width = mediaQuery.width;
    var height = mediaQuery.height;

    final textStyle = const TextStyle(
      fontSize: 20,
      fontFamily: "FontMain",
      fontWeight: FontWeight.bold,
    );

    final String spanText = "One Pack Contains:";
    final textPainter = TextPainter(
      text: TextSpan(text: spanText, style: textStyle),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();

    double textWidth = textPainter.size.width;

    final controller = context.watch<ItemOneController>();

    return Scaffold(
      backgroundColor: Color(0xFFFFA451),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomBack(),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Image.asset(
                      image,
                      height: height * .5,
                      width: width * .5,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.only(
                      top: 20,
                      bottom: 15,
                      left: 15,
                      right: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        topRight: Radius.circular(20),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            color: const Color.fromARGB(255, 0, 0, 0),
                            fontSize: 32,
                            fontFamily: "FontMain",
                          ),
                        ),
                        SizedBox(height: height * .03),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: width * .3,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      controller.decrement();
                                    },
                                    child: Container(
                                      height: 30,
                                      width: 30,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color.fromARGB(20, 0, 0, 0),
                                      ),
                                      child: Center(
                                        child: const Icon(
                                          Icons.remove,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),
                                  ),
                                  Obx(() {
                                    return Text(
                                      controller.count.value.toString(),
                                      style: TextStyle(
                                        color: Colors.black,
                                        fontSize: 24,
                                        fontFamily: "FontMain",
                                      ),
                                    );
                                  }),
                                  InkWell(
                                    onTap: () {
                                      controller.increment();
                                    },
                                    child: Container(
                                      height: 30,
                                      width: 30,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color.fromARGB(20, 0, 0, 0),
                                      ),
                                      child: Center(
                                        child: const Icon(
                                          Icons.add,
                                          color: Color(0xFFF08626),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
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
                                const SizedBox(width: 5),
                                Text(
                                  price.toString(),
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
                        SizedBox(height: height * .1),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    spanText,
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontFamily: "FontMain",
                                    ),
                                  ),
                                  SizedBox(
                                    width: textWidth,
                                    child: Divider(
                                      color: Color(0xFFFFA451),
                                      thickness: 3,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(
                                width: width * .9,
                                child: Text(
                                  "Red Quinoa,Lime,Honey,Blueberries,Strawberries,Mango,Fresh ming.",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontFamily: "FontMain",
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: width * .9,
                                child: Text(
                                  "If you are looking for a new fruit salad to eat today ,quinoa is the perfect brunch for you",
                                  style: TextStyle(
                                    color: const Color.fromARGB(197, 0, 0, 0),
                                    fontFamily: "FontMain",
                                    fontSize: 14,
                                  ),
                                ),
                              ),

                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: width * .3,
                                    child: Container(
                                      height: 60,
                                      width: 60,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color.fromARGB(20, 0, 0, 0),
                                      ),
                                      child: Center(
                                        child: Image.asset(
                                          "assets/images/heart.png",
                                          height: 40,
                                          width: 40,
                                        ),
                                      ),
                                    ),
                                  ),

                                  SizedBox(
                                    width: width * .6,
                                    child: ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Color(0xFFFFA451),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(10),
                                          ),
                                        ),
                                      ),
                                      onPressed: () {},
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 15,
                                        ),
                                        child: Text(
                                          "Add to basket",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontFamily: "FontMain",
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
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
