import 'package:flutter/material.dart';
import 'package:msvn/main.dart';
import 'package:msvn/src/config/color_constants.dart';

class CheckBoxCustom extends StatefulWidget {
  const CheckBoxCustom({super.key});

  @override
  State<CheckBoxCustom> createState() => _CheckBoxCustomState();
}

class _CheckBoxCustomState extends State<CheckBoxCustom> {
  bool checkboxValue = true;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Theme(
        data: ThemeData(
          checkboxTheme: CheckboxThemeData(
            shape: CircleBorder(),
          ),
          unselectedWidgetColor: Color(0xFFF5F5F5),
        ),
        child: Checkbox(
          value: checkboxValue,
          onChanged: (newValue) async {
            setState(() => checkboxValue = newValue!);
          },
          activeColor: ColorConstants().green1MBKE,
        ),
      ),
    );
  }
}
