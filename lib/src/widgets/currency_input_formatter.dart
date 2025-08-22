import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';

class NumericTextFormatter extends TextInputFormatter {
  int maxValue;
  NumericTextFormatter({this.maxValue = -1});
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) {
      return newValue.copyWith(text: '');
    } else if (newValue.text.compareTo(oldValue.text) != 0) {
      final int selectionIndexFromTheRight =
          newValue.text.length - newValue.selection.end;
      final f = NumberFormat("#,###");

      int value = int.parse(newValue.text
          .trim()
          .replaceAll(".", "")
          .replaceAll(",", "")
          .replaceAll("-", "")
          .replaceAll(f.symbols.GROUP_SEP, ''));
      if (maxValue != -1) {
        if (value > maxValue) {
          value = maxValue;
        }
      }
      final number = value;
      final newString = f.format(number).replaceAll(".", ",");
      return TextEditingValue(
        text: newString,
        selection: TextSelection.collapsed(
            offset: newString.length - selectionIndexFromTheRight),
      );
    } else {
      return newValue;
    }
  }
}
