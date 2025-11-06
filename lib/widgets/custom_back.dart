import 'package:flutter/material.dart';

class CustomBack extends StatelessWidget {
  const CustomBack({super.key});

  @override
  Widget build(BuildContext context) {
    var mediaQuery = MediaQuery.sizeOf(context);
    var width = mediaQuery.width;
    return InkWell(
      onTap: () {
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Container(
          width: width * .25,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.all(Radius.circular(30)),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.arrow_back_ios, color: Colors.black),
                Text(
                  "Go Back",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: "FontMain",
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
