import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/widgets/constants.dart';

class ButtonText extends StatefulWidget {
  bool unPress;
  String text;
  bool cancelButton;
  ButtonText(
      {super.key,
      required this.unPress,
      required this.text,
      required this.cancelButton});

  @override
  State<ButtonText> createState() => _ButtonTextState();
}

class _ButtonTextState extends State<ButtonText> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        // width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: (widget.unPress == true)
              ? ColorConstants().mainColor
              : ColorConstants().mainColor.withOpacity(0.4),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: widget.unPress == false
              ? () {
                  // showDialog(
                  //     context: context,
                  //     builder: (context) {
                  //       // return ConfirmAdvanceDialog();
                  //     });
                }
              : null,
          child: Center(
            child: Text(
              widget.text,
              style: GlobalStyles.normalStyle.copyWith(
                fontSize: appBarSize,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
