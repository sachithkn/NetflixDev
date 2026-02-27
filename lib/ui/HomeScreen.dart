import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:netflixdev/ui/components/SideDrawer.dart';
import 'package:netflixdev/ui/components/HomeContent.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 600) {
          return Scaffold(
            body: Row(children: [SideDrawer(), HomeContent()]),
          );
        } else {
          return Scaffold(
            appBar: AppBar(
              title: SvgPicture.asset(
                "assets/images/logo.svg",
                semanticsLabel: "Logo image",
                width: 240,
                height: 40,
              ),
              leading: Builder(
                builder: (context) {
                  return IconButton(
                    icon: Icon(Icons.menu),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  );
                },
              ),
            ),
            drawer: Drawer(child: SideDrawer()),
            body: Flexible(
                child: HomeContent()),
          );
        }
      },
    );
  }
}
