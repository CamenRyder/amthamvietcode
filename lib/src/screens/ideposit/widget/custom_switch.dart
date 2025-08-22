import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:msvn/src/config/color_constants.dart';

class CustomSwitch extends StatefulWidget {
  CustomSwitch({
    Key? key,
    required this.select,
    required this.function,
  }) : super(key: key);
  bool select;
  Function function;
  @override
  State<CustomSwitch> createState() => _CustomSwitchState();
}

class _CustomSwitchState extends State<CustomSwitch> {
  @override
  Widget build(BuildContext context) {
    return FlutterSwitch(
      toggleColor: ColorConstants().white1MBKE,
      activeColor: ColorConstants().blue1MBKE,
      inactiveColor: ColorConstants().grey4MBKE,
      width: 60.0,
      height: 35,
      valueFontSize: 25.0,
      toggleSize: 20.0,
      value: widget.select,
      borderRadius: 30.0,
      padding: 8.0,
      showOnOff: false,
      onToggle: (val) {
        setState(() {
          widget.select = !widget.select;
        });
        if (!val) {
          widget.function();
        }
      },
    );
  }
}
