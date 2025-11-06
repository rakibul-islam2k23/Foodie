import 'package:e_commerce/Controllers/item_one_controller.dart';
import 'package:e_commerce/views/ItemDetailsViews/item_details_screen.dart';
import 'package:e_commerce/Models/basket_model.dart';
import 'package:e_commerce/Models/favorite_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ItemListOne extends StatelessWidget {
  const ItemListOne({super.key});

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.sizeOf(context);
    final width = mediaQuery.width;
    final height = mediaQuery.height;

    final controller = context.watch<ItemOneController>();
    return controller.itemOneList.isEmpty
        ? Center(
          child: Text(
            "Empty Combo",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontFamily: "FontMain",
            ),
          ),
        )
        : ListView.builder(
          itemCount: controller.itemOneList.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            final item = controller.itemOneList[index];
            var model = FavoriteModel(
              title: item["title"],
              image: item["image"],
            );
            var isFavorite = controller.isFavorite(model);
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ItemDetailsScreen(
                        title: controller.itemOneList[index]["title"],
                        image: controller.itemOneList[index]["image"],
                        price: controller.itemOneList[index]["price"],
                      );
                    },
                  ),
                );
              },
              child: Container(
                width: width * 0.40,
                margin: const EdgeInsets.all(15),
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0XFFF7F2FA),
                      spreadRadius: 5,
                      blurRadius: 7,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Heart Icon
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          controller.toggleFavorite(model);
                        },
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_outline,
                          color: isFavorite ? Color(0xFFFFA451) : Colors.black,
                        ),
                      ),
                    ),

                    // Product Image
                    Expanded(child: Image.asset(item["image"])),

                    // Product Title
                    Text(
                      item["title"],
                      style: const TextStyle(
                        fontSize: 16,
                        fontFamily: "FontMain",
                        color: Color(0xFF27214D),
                      ),
                    ),
                    SizedBox(height: height * 0.01),

                    // Price & Add Button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/price.png",
                              height: 18,
                              width: 18,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              item["price"].toString(),
                              style: const TextStyle(
                                color: Color(0xFFF08626),
                                fontSize: 14,
                                fontFamily: "FontMain",
                              ),
                            ),
                          ],
                        ),
                        InkWell(
                          onTap: () {
                            controller.togglebasket(
                              BasketModel(
                                price: controller.itemOneList[index]["price"],
                                title: controller.itemOneList[index]["title"],
                                image: controller.itemOneList[index]["image"],
                              ),
                            );
                          },
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color.fromARGB(20, 0, 0, 0),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Color(0xFFF08626),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
  }
}
