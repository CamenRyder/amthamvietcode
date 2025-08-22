import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class CheckboxCustom extends StatefulWidget {
  bool value;
  Function(bool)? onCheck;
  Widget childTitle;
  CheckboxCustom(
      {super.key,
      required this.value,
      required this.onCheck,
      required this.childTitle});

  @override
  State<CheckboxCustom> createState() => _CheckboxCustomState();
}

class _CheckboxCustomState extends State<CheckboxCustom> {
  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
      child: SizedBox(
        width: GetSize().getWidth(context) - 48,
        child: GestureDetector(
          onTap: widget.onCheck == null
              ? null
              : () {
                  setState(() {
                    widget.value = !widget.value;
                  });
                  widget.onCheck!(widget.value);
                },
          child: Row(
            children: [
              Container(
                width: 25,
                height: 25,
                child: widget.value
                    ? Icon(
                        Icons.check,
                        color: ColorConstants().white1MBKE,
                        size: 20,
                      )
                    : SizedBox(),
                decoration: BoxDecoration(
                  color: widget.value
                      ? ColorConstants().mainColor
                      : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(color: ColorConstants().mainColor),
                ),
              ),
              SizedBox(
                width: 15,
              ),
              Expanded(child: widget.childTitle)
            ],
          ),
        ),
      ),
    );
  }
}
