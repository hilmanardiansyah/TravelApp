import 'package:flutter/material.dart';
import 'package:travel_app/const.dart';
import 'package:iconsax/iconsax.dart';

class TravelHomeScreen extends StatefulWidget {
  const TravelHomeScreen({super.key});

  @override
  State<TravelHomeScreen> createState() => _TravelHomeScreenState();
}

class _TravelHomeScreenState extends State<TravelHomeScreen> {
  int selectedPage = 0;
  List<IconData> icons = [
    Iconsax.home1,
    Iconsax.search_normal,
    Icons.confirmation_number_outlined,
    Icons.bookmark_outline,
    Icons.person_outline,
  ];
  //   List<TravelDestination> popular =
  //     myDestination.where((element) => element.category == "popular").toList();
  // // this means only display those data whose category is recomend
  // List<TravelDestination> recomendate =
  //     myDestination.where((element) => element.category == "recomend").toList();
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: kBackgroundColor, appBar: headerParts());
  }

  AppBar headerParts() {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.white,
      leadingWidth: 180,
      leading: const Row(
        children: [
          SizedBox(width: 15),
          Icon(Iconsax.location, color: Colors.black),
          SizedBox(width: 5),
          Text(
            "Jawa Barat",
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 18,
              color: Colors.black,
            ),
          ),
          Icon(Icons.keyboard_arrow_down, size: 30, color: Colors.black),
        ],
      ),
      actions: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.black12),
          ),
          padding: const EdgeInsets.all(7),
          child: const Stack(
            children: [
              Icon(Iconsax.notification, color: Colors.black, size: 30),
              Positioned(
                top: 5,
                right: 5,
                child: CircleAvatar(radius: 5, backgroundColor: Colors.red),
              ),
            ],
          ),
        ),
        const SizedBox(width: 15),
      ],
    );
  }
}
