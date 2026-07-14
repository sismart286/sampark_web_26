import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sampark_web_26/Controllers/AppController.dart';

class MainInfo extends StatelessWidget {
  const MainInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final isMobile = w < 768;
    AppController appController = Get.put(AppController());

    return isMobile
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _textSection(context, isMobile, appController),
              SizedBox(height: 20),
              _imageSection(context, isMobile),
            ],
          )
        : Row(
            children: [
              Expanded(child: _textSection(context, isMobile, appController)),
              SizedBox(width: 20),
              Expanded(child: _imageSection(context, isMobile)),
            ],
          );
  }
}

//TEXT SECTION
Widget _textSection(
  BuildContext context,
  bool isMobile,
  AppController appController,
) {
  final theme = Theme.of(context);

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Image.asset("assets/photos/appIcon.png", width: 40, height: 40),
          const SizedBox(width: 10),
          Text(
            "SAMPARK",
            style: TextStyle(
              fontSize: isMobile ? 28 : 40,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.onBackground,
            ),
          ),
        ],
      ),

      Text(
        "The Best App For Connecting with",
        style: TextStyle(
          fontSize: isMobile ? 20 : 40,
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onBackground,
        ),
      ),
      Text(
        "Your Friends",
        style: TextStyle(
          fontSize: isMobile ? 20 : 40,
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.onBackground,
        ),
      ),
      const SizedBox(width: 8),
      Text(
        "App version*1.0",
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w200,
          color: Colors.green,
        ),
      ),

      const SizedBox(height: 10),

      Text(
        "Sampark is a modern, high-performance chat application designed to bridge the gap between seamless communication and absolute privacy. Built for speed and reliability, Sampark—meaning Connection—empowers users to stay in touch with friends, family, and colleagues through instant messaging, high-quality voice calls, and crisp video conferencing.",
        style: TextStyle(
          fontSize: isMobile ? 13 : 15,
          fontWeight: FontWeight.w300,
          color: Colors.white,
        ),
      ),

      const SizedBox(height: 20),

      //BUTTON
      ElevatedButton(
        onPressed: () {
          appController.downloadApk();
        },
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isMobile ? 20 : 30,
            vertical: isMobile ? 14 : 20,
          ),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.android, size: 24, color: Colors.white),
              SizedBox(width: 10),
              Text(
                "Download App",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

//IMAGE SECTION
Widget _imageSection(BuildContext context, bool isMobile) {
  final theme = Theme.of(context);

  return Center(
    child: AspectRatio(
      aspectRatio: 1.2,
      child: Container(
        margin: EdgeInsets.only(top: isMobile ? 10 : 0),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary,
          shape: BoxShape.circle,
          image: const DecorationImage(
            image: AssetImage("assets/photos/main.png"),
            fit: BoxFit.cover,
          ),
        ),
      ),
    ),
  );
}
