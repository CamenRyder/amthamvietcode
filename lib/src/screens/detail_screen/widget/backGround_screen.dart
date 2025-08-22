import 'package:flutter/material.dart';
// ignore: prefer_typing_uninitialized_variables

class BackGroundScreen extends StatefulWidget {
  const BackGroundScreen({super.key});

  @override
  State<BackGroundScreen> createState() => _BackGroundScreenState();
}

class _BackGroundScreenState extends State<BackGroundScreen> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.cover,
              image: Image.asset(
                "assets/images/png/everning_background.png",
              ).image,
            ),
          ),
        ),
        Container(color: const Color.fromRGBO(61, 61, 61, 0.6)),
      ],
    );
  }
}
