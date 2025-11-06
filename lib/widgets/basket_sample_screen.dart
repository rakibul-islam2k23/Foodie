import 'package:e_commerce/Controllers/item_one_controller.dart';
import 'package:e_commerce/Models/basket_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BasketSampleScreen extends StatelessWidget {
  const BasketSampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.sizeOf(context);
    var width = mediaQuery.width;
    var height = mediaQuery.height;
    final controller = context.watch<ItemOneController>();
    return controller.bList.isEmpty
        ? Center(
          child: Text(
            "Nothing In Basket",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontFamily: "FontMain",
            ),
          ),
        )
        : ListView.builder(
          itemCount: controller.bList.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            return Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        height: height * .1,
                        width: width * .2,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(.1),
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(15),
                          child: Image.asset(controller.bList[index].image),
                        ),
                      ),
                      SizedBox(width: width * .1),
                      Text(
                        controller.bList[index].title,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontFamily: "FontMain",
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      controller.togglebasket(
                        BasketModel(
                          price: controller.bList[index].price,
                          title: controller.bList[index].title,
                          image: controller.bList[index].image,
                        ),
                      );
                    },
                    child: Row(
                      children: [
                        Image.asset(
                          "assets/images/price.png",
                          height: 20,
                          width: 20,
                          color: Colors.black,
                        ),
                        SizedBox(width: 5),
                        Text(
                          controller.bList[index].price.toString(),
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontFamily: "FontMain",
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
  }
}
