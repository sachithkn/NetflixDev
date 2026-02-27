import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SideDrawer extends StatelessWidget {
  const SideDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black45,
      width: 280,
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 64),
            decoration: BoxDecoration(color: Colors.black45),
            child: SvgPicture.asset(
              "assets/images/logo.svg",
              semanticsLabel: "Logo image",
            ),
          ),
          ListItem(isHeading: true, isSelected: false, title: "Menu", icon: null),
          ListItem(isHeading: false, isSelected: true, title: "Home", icon: Icons.home),
          ListItem(isHeading: false, isSelected: false, title: "Tv Shows", icon: Icons.tv),
          ListItem(isHeading: false, isSelected: false, title: "Movies", icon: Icons.movie),
          ListItem(isHeading: false, isSelected: false, title: "Recently added", icon: Icons.recent_actors),
          ListItem(isHeading: false, isSelected: false, title: "My List", icon: Icons.list),
          ListItem(isHeading: true, isSelected: false, title: "Settings", icon: null),
          ListItem(isHeading: false, isSelected: false, title: "Change Plans", icon: Icons.change_circle),
          ListItem(isHeading: false, isSelected: false, title: "FAQ", icon: Icons.question_mark),
          ListItem(isHeading: false, isSelected: false, title: "Help Center", icon: Icons.help),
          ListItem(isHeading: false, isSelected: false, title: "Terms of use", icon: Icons.branding_watermark),
          ListItem(isHeading: false, isSelected: false, title: "Privacy", icon: Icons.privacy_tip),
          SizedBox(height: 30,),
          ListItem(isHeading: false, isSelected: false, title: "Question? Contact us.", icon: Icons.contact_page),
        ],
      ),
    );
  }
}

class ListItem extends StatelessWidget {
  final bool isHeading;
  final bool isSelected;
  final String title;
  final IconData? icon;

  const ListItem({
    super.key,
    required this.isHeading,
    required this.isSelected,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          if(icon != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Icon(
                size: 16,
                color: isSelected ? Colors.white : Colors.grey,
                icon),
            ),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                style: TextStyle(
                  color: isSelected || isHeading? Colors.white : Colors.grey ,
                  fontSize: isHeading ? 16 : 14,
                ),
                (isHeading) ? title.toUpperCase() : title,
              ),
              Container(
                width: 20,
                height: 1,
                color: (isHeading) ? Colors.white : Colors.transparent,
              )
            ],
          ),

        ]
      ),
    );
  }
}
