import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class BuildPage extends StatelessWidget {
  final String title;
  final String content;
  final String pathImage;
  const BuildPage({
    required this.content,
    required this.pathImage,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.bottomCenter,
      padding: EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Spacer(),
          Text(
            title,
            style: GlobalStyles.boldStyle.copyWith(
              fontSize: 40,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).primaryColorDark,
            ),
          ),
          SizedBox(
            height: 12,
          ),
          Text(
            content,
            style: GlobalStyles.normalStyle.copyWith(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Theme.of(context).primaryColorDark,
            ),
            softWrap: true,
          ),
          SizedBox(
            height: 90,
          ),
          Center(child: Image.asset(pathImage)),
          SizedBox(
            height: 60,
          ),
          Spacer(),
        ],
      ),
    );
  }
}
