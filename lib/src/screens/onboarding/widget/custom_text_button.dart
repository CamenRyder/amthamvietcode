import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

// ignore: must_be_immutable
class CustomTextButton extends StatefulWidget {
  String text;
  Function()? onTap;
  bool unline;
  CustomTextButton(
      {super.key, required this.text, this.onTap, this.unline = false});

  @override
  State<CustomTextButton> createState() => _CustomTextButtonState();
}

class _CustomTextButtonState extends State<CustomTextButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: InkWell(
        onTap: widget.onTap,
        child: AutoSizeText(
          widget.text,
          style: GlobalStyles.boldStyle.copyWith(
              fontSize: 12,
              decoration: widget.unline ? TextDecoration.underline : null,
              color: ColorConstants().grey2MBKE),
        ),
      ),
    );
  }
}
