import 'package:flutter/material.dart';
import 'package:msvn/main.dart';

class TextFiledCustom extends StatefulWidget {
  TextEditingController? textController;
  String text;
  bool obscureText;
  Function(String) onChanged;
  TextFiledCustom(
      {super.key,
      required this.textController,
       this.obscureText=true,
      required this.onChanged,
      required this.text});

  @override
  State<TextFiledCustom> createState() => _TextFiledCustomState();
}

class _TextFiledCustomState extends State<TextFiledCustom> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged: (value) {
        widget.onChanged(value);
      },
      cursorColor: ColorConstants.white1MBKED,
      controller: widget.textController,
      // autofocus: true,
      obscureText: widget.obscureText,
      // textAlign: TextAlign.end,
      decoration: InputDecoration(
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants().red1MBKE,
            width: 1,
          ),
        ),
        contentPadding: EdgeInsets.all(10),
        isCollapsed: true,

        labelStyle: GlobalStyles.normalStyle,
        hintStyle: GlobalStyles.boldStyle
            .copyWith(color: ColorConstants().white1MBKE, fontSize: 12),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        // errorBorder: OutlineInputBorder(
        //   borderSide: BorderSide(
        //     color: Color(0x00000000),
        //     width: 2,
        //   ),
        //   borderRadius: BorderRadius.circular(2),
        // ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: ColorConstants.red1MBKED,
            width: 1,
          ),
          borderRadius: BorderRadius.circular(5),
        ),
        // filled: true,
      ),
      validator: (value) {
        if (value?.isEmpty ?? true) {
          return '${widget.text} ' + LocaleKeys.is_required;
        }
        return null;
      },

      style: GlobalStyles.boldStyle
          .copyWith(color: ColorConstants().white1MBKE, fontSize: 14),
    );
  }
}
