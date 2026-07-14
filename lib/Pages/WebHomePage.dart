import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sampark_web_26/Controllers/AppController.dart';
import 'package:sampark_web_26/Widgets/Devider.dart';
import 'package:sampark_web_26/Widgets/MainInfo.dart';
import 'package:sampark_web_26/Widgets/ScreenShots.dart';
import 'package:sampark_web_26/Widgets/WebFeatureTile.dart';

class WebHomePage extends StatelessWidget {
  const WebHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    bool isMobile = w < 768;
    AppController appController = Get.put(AppController());

    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.message),
        title: Text("Web Home Page"),
        actions: [
          ElevatedButton.icon(
            onPressed: () {
              appController.downloadApk();
            },
            icon: Icon(Icons.download),
            label: Text("Download app"),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(40),
        child: SingleChildScrollView(
          child: Column(
            children: [
              MainInfo(),
              SizedBox(height: 40),
              MyDevider(height: 5),
              SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Features",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onBackground,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              isMobile
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        WebFeatureTile(
                          icon: Icons.info,
                          title: "Easy to use",
                          description:
                              "Sampark App is a easy to use app where you can connect with each other",
                        ),
                        const SizedBox(height: 20),
                        WebFeatureTile(
                          icon: Icons.info,
                          title: "Easy to use",
                          description:
                              "Sampark App is a easy to use app where you can connect with each other",
                        ),
                        const SizedBox(height: 20),
                        WebFeatureTile(
                          icon: Icons.info,
                          title: "Easy to use",
                          description:
                              "Sampark App is a easy to use app where you can connect with each other",
                        ),
                        const SizedBox(height: 20),
                        WebFeatureTile(
                          icon: Icons.info,
                          title: "Easy to use",
                          description:
                              "Sampark App is a easy to use app where you can connect with each other",
                        ),
                        const SizedBox(height: 20),
                      ],
                    )
                  : Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 25,
                      runSpacing: 25,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            WebFeatureTile(
                              icon: Icons.info,
                              title: "Easy to use",
                              description:
                                  "Sampark App is a easy to use app where you can connect with each other",
                            ),
                            const SizedBox(width: 40),

                            WebFeatureTile(
                              icon: Icons.info,
                              title: "Easy to use",
                              description:
                                  "Sampark App is a easy to use app where you can connect with each other",
                            ),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            WebFeatureTile(
                              icon: Icons.info,
                              title: "Easy to use",
                              description:
                                  "Sampark App is a easy to use app where you can connect with each other",
                            ),
                            const SizedBox(width: 40),
                            WebFeatureTile(
                              icon: Icons.info,
                              title: "Easy to use",
                              description:
                                  "Sampark App is a easy to use app where you can connect with each other",
                            ),
                          ],
                        ),
                      ],
                    ),
              SizedBox(height: 60),
              MyDevider(height: 3),
              SizedBox(height: 40),
              ScreenShots(),
              SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }
}
