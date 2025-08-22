import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
// ignore: prefer_typing_uninitialized_variables

class BackGroundScreen extends StatefulWidget {
  const BackGroundScreen({super.key});

  @override
  State<BackGroundScreen> createState() => _BackGroundScreenState();
}

class _BackGroundScreenState extends State<BackGroundScreen> {
  @override
  int index = 0;
  DateTime time = DateTime.now();
  void getTime() {
    if (time.hour > 6 && time.hour < 12) {
      index = 0;
    } else if (time.hour > 12 && time.hour < 18) {
      index = 1;
    } else {
      index = 2;
    }
    setState() {
      index;
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTime();
  }

  List<String> backGrounds = [
    'assets/images/png/morning_backround.png',
    'assets/images/png/afternool_background.png',
    'assets/images/png/everning_background.png'
  ];
  List<Color> colors = [
    const Color.fromRGBO(219, 238, 251, 0.6),
    Color(0xA2F8EFD8),
    const Color.fromRGBO(61, 61, 61, 0.41)
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        backGroundImage(),
        Container(
            height: GetSize().getHeight(context),
            width: GetSize().getWidth(context),
            color: colors[index]),
      ],
    );
  }

  Widget backGroundImage() {
    return Container(
      height: GetSize().getHeight(context),
      width: GetSize().getWidth(context),
      decoration: BoxDecoration(
        image: DecorationImage(
          fit: BoxFit.cover,
          image: Image.asset(
            backGrounds[index],
          ).image,
        ),
      ),
    );
  }
}
