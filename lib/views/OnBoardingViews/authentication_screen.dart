import 'package:e_commerce/views/HomeViews/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AuthenticationScreen extends StatelessWidget {
  const AuthenticationScreen({super.key});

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
                "assets/images/authentication_screen.png",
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
                        "What is your firstname?",
                        style: TextStyle(
                          color: const Color.fromARGB(218, 0, 0, 0),
                          fontSize: 20,
                          fontFamily: "FontMain",
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                      SizedBox(height: height * .01),
                      TextFormField(
                        maxLines: 1,
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontFamily: "FontMain",
                        ),
                        keyboardType: TextInputType.name,
                        textAlign: TextAlign.start,
                        cursorColor: Colors.black,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(10)),
                            borderSide: BorderSide.none,
                          ),
                          filled: true, // Enable background fill
                          fillColor: const Color.fromARGB(20, 0, 0, 0),
                          hintText: "Tony",
                          hintStyle: TextStyle(
                            color: Colors.black38,
                            fontSize: 20,
                            fontFamily: "FontMain",
                          ),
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
                        Get.to(HomeScreen());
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
                          "Start Ordering",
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
