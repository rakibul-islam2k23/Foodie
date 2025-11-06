import 'package:e_commerce/views/OnBoardingViews/authentication_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.sizeOf(context);
    var width = mediaQuery.width;
    var height = mediaQuery.height;
    return Scaffold(
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(color: Color(0xFFFFA451)),
            width: double.infinity,
            height: height * .6,
            child: Center(
              child: Image.asset(
                "assets/images/welcome_screen.png",
                width: width * .8,
                height: height * .7,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: height * .02),
            child: Container(
              decoration: BoxDecoration(color: Colors.white),
              width: double.infinity,
              height: height * .4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        textAlign: TextAlign.start,
                        "Get The Freshest Fruit Salad Combo",
                        style: TextStyle(
                          color: const Color.fromARGB(218, 0, 0, 0),
                          fontSize: 20,
                          fontFamily: "FontMain",
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(height: height * .01),
                      Text(
                        textAlign: TextAlign.start,
                        "We deliver the best and freshest fruit salad in town.Oeder for a combo today!!!",
                        style: TextStyle(
                          color: const Color.fromARGB(103, 0, 0, 0),
                          fontSize: 16,
                          fontFamily: "FontMain",
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(10)),
                    ),
                    child: ElevatedButton(
                      onPressed: () {
                        Get.to(AuthenticationScreen());
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFFA451),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ), // Custom circular radius of 20
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: height * .02),
                        child: Text(
                          "Lets Continue",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontFamily: "FontMain",
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
