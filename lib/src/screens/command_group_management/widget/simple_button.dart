import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class SimpleButton extends StatelessWidget {
  String text;
  Function function;
  SimpleButton({
    required this.text,
    required this.function,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        function();
      },
      child: Container(
        padding: EdgeInsets.all(3),
        child: Text(
          text,
          style: GlobalStyles2.normalStyle.copyWith(
              color: Theme.of(context).primaryColorDark,
              fontSize: appBarSize,
              fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
