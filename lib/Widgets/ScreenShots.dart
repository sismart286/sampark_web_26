import 'package:flutter/material.dart';

class ScreenShots extends StatelessWidget {
  const ScreenShots({super.key});

  @override
  Widget build(BuildContext context) {
    var images = [
      "assets/photos/1.png",
      "assets/photos/2.png",
      "assets/photos/3.png",
      "assets/photos/4.png",
    ];

    return Column(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "ScreenShots",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            SizedBox(height: 40),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: images
                    .map((e) => Image.asset(e, width: 150, height: 200))
                    .toList(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
