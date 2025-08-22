import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class OtpInput extends StatefulWidget {
  final TextEditingController controller;
  final bool autoFocus;
  Function(String)? onChanged;
  OtpInput(this.controller, this.autoFocus, this.onChanged, {Key? key})
      : super(key: key);

  @override
  State<OtpInput> createState() => _OtpInputState();
}

class _OtpInputState extends State<OtpInput> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 30,
      child: TextField(
        autofocus: widget.autoFocus,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.name,
        controller: widget.controller,
        // maxLength: 1,
        cursorColor: Colors.white,
        decoration: InputDecoration(
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: widget.controller.text.isNotEmpty
                    ? ColorConstants().transparentMBKE
                    : ColorConstants().white1MBKE,
                width: 1,
              ),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(
                color: ColorConstants().mainColor,
                width: 1,
              ),
              // borderRadius: const BorderRadius.only(
              //   topLeft: Radius.circular(4.0),
              //   topRight: Radius.circular(4.0),
              // ),
            ),
            counterText: '',
            hintStyle:
                TextStyle(color: ColorConstants().white1MBKE, fontSize: 25.0)),
        onChanged: (value) {
          if (value.length == 1) {
            FocusScope.of(context).nextFocus();
          } else {
            widget.controller.clear();
            setState(() {
              widget.controller.text = value[value.length - 1];
            });
            FocusScope.of(context).nextFocus();
          }
          widget.onChanged!(widget.controller.text);
          print("value: " + value);
        },
        style: TextStyle(color: ColorConstants().white1MBKE, fontSize: 30.0),
      ),  
    );
  }
}
