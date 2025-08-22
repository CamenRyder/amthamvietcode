import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class TextFileFilter extends StatelessWidget {
  TextEditingController controller;
  TextFileFilter({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      autofocus: true,
      decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: ColorConstants.grey6MBKED,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: ColorConstants.grey6MBKED,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: ColorConstants.grey6MBKED,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: ColorConstants.grey6MBKED,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          suffix: Text("VND")),
      style: GlobalStyles.normalStyle,
    );
  }
}
