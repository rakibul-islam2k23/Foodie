import 'package:e_commerce/Models/basket_model.dart';
import 'package:e_commerce/Models/favorite_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemOneController extends ChangeNotifier {
  List<Map> itemOneList = [
    {
      "title": "Honey lime combo",
      "price": 5000,
      "image": "assets/images/item_one.png",
    },
    {
      "title": "Berry mango combo",
      "price": 6000,
      "image": "assets/images/item_two.png",
    },
    {
      "title": "Honey lime ",
      "price": 7000,
      "image": "assets/images/item_one.png",
    },
    {
      "title": "Berry mango ",
      "price": 8000,
      "image": "assets/images/item_two.png",
    },
  ];
  List<Map> itemTwoList = [
    {
      "title": "Quinoa fruit salad",
      "price": 4000,
      "image": "assets/images/item_three.png",
      "color": Color(0xFFF1EFF6),
    },
    {
      "title": "Tropical fruit salad",
      "price": 10000,
      "image": "assets/images/item_four.png",
      "color": Color(0xFFFEF0F0),
    },
    {
      "title": "Honey lime combo",
      "price": 2000,
      "image": "assets/images/item_one.png",
      "color": Color(0xFFF7F2FA),
    },
    {
      "title": "Berry mango combo",
      "price": 8000,
      "image": "assets/images/item_two.png",
      "color": Color(0xFFF1EFF6),
    },
  ];

  final List<FavoriteModel> fmList = [];

  //check korbo item ache kina
  bool isFavorite(FavoriteModel model) {
    return fmList.any((element) => element.title == model.title);
  }

  //toggle and state change korbo
  void toggleFavorite(FavoriteModel model) {
    if (isFavorite(model)) {
      //remove korbo
      fmList.removeWhere((element) => element.title == model.title);
    } else {
      //add korbo
      fmList.add(model);
    }
    notifyListeners();
  }

  List<BasketModel> bList = [];

  //check korbo item ache kina
  bool isBasket(BasketModel model) {
    return bList.any((element) => element.title == model.title);
  }

  //toggle and state change korbo
  void togglebasket(BasketModel model) {
    if (isBasket(model)) {
      //remove korbo
      bList.removeWhere((element) => element.title == model.title);
    } else {
      //add korbo
      bList.add(model);
    }
    notifyListeners();
  }

  RxInt count = RxInt(1);
  increment() {
    if (count >= 0) {
      count++;
    }
  }

  decrement() {
    if (count >= 2) {
      count--;
    }
  }
}
