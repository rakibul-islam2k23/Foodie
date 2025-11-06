import 'package:e_commerce/Controllers/item_one_controller.dart';
import 'package:e_commerce/Models/favorite_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoriteSampleScreen extends StatelessWidget {
  const FavoriteSampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.sizeOf(context);
    var width = mediaQuery.width;
    var height = mediaQuery.height;

    final controller = context.watch<ItemOneController>();

    return controller.fmList.isEmpty
        ? Center(
          child: Text(
            "No Favorite",
            style: TextStyle(
              color: Colors.black,
              fontSize: 20,
              fontFamily: "FontMain",
            ),
          ),
        )
        : ListView.builder(
          itemCount: controller.fmList.length,
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final item = controller.fmList[index];
            var model = FavoriteModel(title: item.title, image: item.image);
            var isFavorite = controller.isFavorite(model);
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
                          child: Image.asset(controller.fmList[index].image),
                        ),
                      ),
                      SizedBox(width: width * .1),
                      Text(
                        controller.fmList[index].title,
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
                      controller.toggleFavorite(model);
                    },
                    child: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_outline,
                      color: isFavorite ? Color(0xFFFFA451) : Colors.black,
                    ),
                  ),
                ],
              ),
            );
          },
        );
  }
}
